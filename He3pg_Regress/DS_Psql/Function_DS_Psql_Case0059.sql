-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试特殊字符和格式化输出（设置显示格式为 asciidoc）
prepare q as select ' | = | lkjsafi\\/ /oeu rio)(!@&*#)*(!&@*) \ (&' as " | -- | 012345678 9abc def!*@#&!@(*&*~~_+-=\ \", '11' as "0123456789", 11 as int from generate_series(1,10) as n;
\pset format asciidoc
\pset expanded off
\pset border 0
execute q;
-- 预期结果：成功，输出结果