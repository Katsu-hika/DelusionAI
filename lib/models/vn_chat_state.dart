import 'package:chatia_proj/database/database.dart' show AppSetting;
import 'package:chatia_proj/models/cg_scene.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:chatia_proj/models/vn_chatlog.dart';

class VnChatState {
  final VnChatLog? log;
  final List<ExpressionModel>? expressions;
  final AppSetting appSettings;
  final String? backgroundImgPath;
  final List<CgSceneModel>? cgScenes;
  final int startingExpressionSheet;

  VnChatState({
    this.log,
    this.expressions,
    required this.appSettings,
    this.backgroundImgPath,
    this.cgScenes,
    this.startingExpressionSheet = 1,
  });
}
