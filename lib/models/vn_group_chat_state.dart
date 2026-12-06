import 'package:chatia_proj/database/database.dart' show AppSetting;
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/vn_group_chatlog.dart';

class VnGroupChatState {
  final VnGroupChatLog? log;
  final List<ExpressionModel>? expressions;
  final AppSetting appSettings;
  final String? backgroundImgPath;
  final int initialExpressionSheet;

  VnGroupChatState({
    this.log,
    this.expressions,
    required this.appSettings,
    this.backgroundImgPath,
    this.initialExpressionSheet = 1,
  });
}
