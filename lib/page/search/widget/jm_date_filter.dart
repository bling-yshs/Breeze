import 'package:zephyr/i18n/strings.g.dart';
import 'package:zephyr/network/http/plugin/jm_web_search.dart';

/// 为禁漫网页搜索添加年份和月份选项。
///
/// 根据图源 [source] 和搜索参数 [extern] 判断是否使用网页搜索，
/// 将单选项追加到 [fields]，并在 [values] 中设置默认值。
void addJmDateFields(
  String source,
  Map<String, dynamic> extern,
  List<Map<String, dynamic>> fields,
  Map<String, dynamic> values,
) {
  if (source != jmWebSearchPluginId ||
      (extern['path']?.toString().trim().isNotEmpty ?? false)) {
    return;
  }
  values['jmYear'] = 0;
  values['jmMonth'] = 0;
  final currentYear = DateTime.now().year;
  fields.addAll([
    {
      'key': 'jmYear',
      'kind': 'choice',
      'label': '年份',
      'options': [
        {'label': t.common.all, 'value': 0},
        for (var year = currentYear; year >= 2017; year--)
          {'label': '$year', 'value': year},
      ],
    },
    {
      'key': 'jmMonth',
      'kind': 'choice',
      'label': '月份',
      'options': [
        {'label': t.common.all, 'value': 0},
        for (var month = 1; month <= 12; month++)
          {'label': '${month}月', 'value': month},
      ],
    },
  ]);
}
