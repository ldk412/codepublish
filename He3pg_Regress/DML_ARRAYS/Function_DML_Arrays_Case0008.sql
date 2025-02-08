-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 测试数组下标边界情况
SELECT ('{}'::int[])[1][2][3][4][5][6][7];
SELECT ('{{{1},{2},{3}},{{4},{5},{6}}}'::int[])[1][NULL][1];
SELECT ('{{{1},{2},{3}},{{4},{5},{6}}}'::int[])[1][NULL:1][1];
SELECT ('{{{1},{2},{3}},{{4},{5},{6}}}'::int[])[1][1:NULL][1];

-- 清理环境