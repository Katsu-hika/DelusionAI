import 'dart:io';

import 'package:chatia_proj/core/expression_sheets.dart';
import 'package:chatia_proj/core/locator.dart';
import 'package:chatia_proj/core/snackbar_service.dart';
import 'package:chatia_proj/materials/character_tile.dart';
import 'package:chatia_proj/materials/custom_text_button.dart';
import 'package:chatia_proj/materials/error_page.dart';
import 'package:chatia_proj/models/character.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/group_expression.dart';
import 'package:chatia_proj/models/visual_novel_greeting.dart';
import 'package:chatia_proj/repository/alternate_greetings_repository.dart';
import 'package:chatia_proj/repository/character_repository.dart';
import 'package:chatia_proj/repository/group_repository.dart';
import 'package:flutter/material.dart';

class GroupEditExpressionsPage extends StatefulWidget {
  final int groupId;
  final int vnScenarioId;
  final int initialSheet;
  const GroupEditExpressionsPage({
    super.key,
    required this.groupId,
    required this.vnScenarioId,
    this.initialSheet = 1,
  });

  @override
  State<GroupEditExpressionsPage> createState() =>
      _GroupEditExpressionsPageState();
}

class _GroupEditExpressionsPageState extends State<GroupEditExpressionsPage> {
  static const List<String> _expressionNames = [
    'neutral',
    'happy',
    'sad',
    'angry',
    'surprised',
    'flustered',
    'smug',
  ];

  final _CharacterExpressionsController _character1Controller =
      _CharacterExpressionsController();
  final _CharacterExpressionsController _character2Controller =
      _CharacterExpressionsController();

  late int _selectedSheet;

  Character? _character1;
  Character? _character2;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _selectedSheet = widget.initialSheet < 1
        ? 1
        : widget.initialSheet > kMaxExpressionSheets
            ? kMaxExpressionSheets
            : widget.initialSheet;
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final group = await locator<GroupRepository>().getGroup(widget.groupId);
      if (group == null) {
        setState(() {
          _loading = false;
          _error = 'Group not found.';
        });
        return;
      }

      final character1 =
          await locator<CharacterRepository>().getCharacter(group.characterId1);
      final character2 =
          await locator<CharacterRepository>().getCharacter(group.characterId2);

      final scenarios1 = await locator<AlternateGreetingsRepository>()
          .getAllVisualNovelGreetingsFromCharacter(group.characterId1);
      final scenarios2 = await locator<AlternateGreetingsRepository>()
          .getAllVisualNovelGreetingsFromCharacter(group.characterId2);

      if (!mounted) return;
      setState(() {
        _character1 = character1;
        _character2 = character2;
        _character1Controller.scenarios = scenarios1;
        _character2Controller.scenarios = scenarios2;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  Future<void> _loadExpressions(
    _CharacterExpressionsController controller,
  ) async {
    final scenarioId = controller.selectedScenarioId;
    if (scenarioId == null) return;

    setState(() {
      controller.loadingExpressions = true;
      controller.expressions = [];
    });

    try {
      final expressions =
          await locator<AlternateGreetingsRepository>().getExpressions(
        scenarioId,
      );
      if (!mounted) return;
      setState(() {
        controller.expressions = expressions;
        controller.loadingExpressions = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        controller.loadingExpressions = false;
      });
    }
  }

  List<ExpressionModel> _orderedExpressions(List<ExpressionModel> expressions, int sheet) {
    final byName = <String, ExpressionModel>{};
    for (final expression in expressions) {
      // Only the selected expression sheet is copied into the group scenario.
      if (expression.sheet == sheet) {
        byName[expression.name] = expression;
      }
    }
    return [
      for (final name in _expressionNames)
        if (byName[name] != null) byName[name]!,
    ];
  }

  Future<void> _saveExpressions() async {
    final scenario1Id = _character1Controller.selectedScenarioId;
    final scenario2Id = _character2Controller.selectedScenarioId;
    if (scenario1Id == null || scenario2Id == null) {
      SnackbarService.showSnackbar(
        'Select a scenario for both characters before saving.',
      );
      return;
    }

    final character1 = _character1;
    final character2 = _character2;
    if (character1 == null ||
        character2 == null ||
        character1.id == null ||
        character2.id == null) {
      SnackbarService.showSnackbar('Characters not found.');
      return;
    }

    try {
      final expressions1 = await locator<AlternateGreetingsRepository>()
          .getExpressions(scenario1Id);
      final expressions2 = await locator<AlternateGreetingsRepository>()
          .getExpressions(scenario2Id);

      final groupExpressions = <GroupExpressionModel>[
        ..._buildGroupExpressions(expressions1, character1.id!, _selectedSheet),
        ..._buildGroupExpressions(expressions2, character2.id!, _selectedSheet),
      ];

      await locator<AlternateGreetingsRepository>()
          .updateGroupVnExpressionsSimple(
        widget.vnScenarioId,
        groupExpressions,
        _selectedSheet,
      );
      SnackbarService.showSnackbar('Group expressions saved.');
      print("expressions saved = \n");
      for(var exp in groupExpressions){
        print("expression = name: ${exp.name} | meaning: ${exp.meaning} | vnscenarioId: ${exp.vnScenarioId} | characterId: ${exp.characterId} | expressionImgPath: ${exp.expressionImgPath} | nude: ${exp.nude}");
      }
    } catch (e) {
      SnackbarService.showSnackbar(e.toString());
    }
  }

  List<GroupExpressionModel> _buildGroupExpressions(
    List<ExpressionModel> expressions,
    int characterId,
    int sheet,
  ) {
    final result = <GroupExpressionModel>[];
    for (final expression in expressions) {
      // Only the selected expression sheet is copied into the group scenario.
      if (expression.sheet != sheet) {
        continue;
      }
      result.add(
        GroupExpressionModel(
          name: expression.name,
          meaning: expression.meaning,
          vnScenarioId: widget.vnScenarioId,
          characterId: characterId,
          expressionImgPath: expression.expressionImgPath,
          sheet: sheet,
        ),
      );
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Group Expressions'),
        actions: [
          FutureTextButton(
            onPressed: () async {
              await _saveExpressions();
            },
            child: const Text('Save'),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorPage(errorException: _error);
    }

    final name1 = _character1?.name ?? 'Character 1';
    final name2 = _character2?.name ?? 'Character 2';

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: InputDecorator(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Expression Sheet",
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _selectedSheet,
                  isExpanded: true,
                  items: List<DropdownMenuItem<int>>.generate(
                    kMaxExpressionSheets,
                    (int index) {
                      final int sheet = index + 1;
                      return DropdownMenuItem<int>(
                        value: sheet,
                        child: Text(expressionSheetLabel(sheet)),
                      );
                    },
                  ),
                  onChanged: (int? sheet) {
                    if (sheet == null) return;
                    setState(() {
                      _selectedSheet = sheet;
                    });
                  },
                ),
              ),
            ),
          ),
          TabBar(
            tabs: [
              Tab(text: name1),
              Tab(text: name2),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                if (_character1 != null)
                  _buildCharacterPage(_character1!, _character1Controller)
                else
                  const Center(child: Text('Character 1 not found.')),
                if (_character2 != null)
                  _buildCharacterPage(_character2!, _character2Controller)
                else
                  const Center(child: Text('Character 2 not found.')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacterPage(
    Character character,
    _CharacterExpressionsController controller,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CharacterTile(character: character),
        const SizedBox(height: 16),
        DropdownButtonFormField<int>(
          initialValue: controller.selectedScenarioId,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Visual Novel Scenario',
          ),
          items: controller.scenarios
              .map(
                (scenario) => DropdownMenuItem<int>(
                  value: scenario.id,
                  child: Text(
                    scenario.scenarioSummary == null ||
                            scenario.scenarioSummary!.isEmpty
                        ? '[Untitled Visual Novel]'
                        : scenario.scenarioSummary!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            setState(() {
              controller.selectedScenarioId = value;
            });
          },
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: controller.selectedScenarioId == null
              ? null
              : () => _loadExpressions(controller),
          icon: const Icon(Icons.remove_red_eye),
          label: const Text('View Expressions'),
        ),
        const SizedBox(height: 16),
        if (controller.loadingExpressions)
          const Center(child: CircularProgressIndicator())
        else if (controller.expressions.isNotEmpty) ...[
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: _orderedExpressions(controller.expressions, _selectedSheet)
                .map((expression) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.file(
                      File(expression.expressionImgPath),
                      width: 110,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(expression.name),
                ],
              );
            }).toList(),
          ),
        ] else
          const Text(
            'Select a scenario and tap "View Expressions" to preview its sprite sheet.',
          ),
      ],
    );
  }
}

class _CharacterExpressionsController {
  List<VisualNovelScenarioModel> scenarios = [];
  int? selectedScenarioId;
  List<ExpressionModel> expressions = [];
  bool loadingExpressions = false;
}
