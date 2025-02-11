-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON anyarray 列
--将 pg_stats 表中的 histogram_bounds 列转换为 JSON，成功
SELECT to_json(histogram_bounds) histogram_bounds
FROM pg_stats
WHERE attname = 'tmplname' AND tablename = 'pg_pltemplate';

