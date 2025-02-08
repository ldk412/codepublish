-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 测试 `array_length` 函数
SELECT array_length(array[1,2,3], 1);
SELECT array_length(array[[1,2,3], [4,5,6]], 0);
SELECT array_length(array[[1,2,3], [4,5,6]], 1);
SELECT array_length(array[[1,2,3], [4,5,6]], 2);
SELECT array_length(array[[1,2,3], [4,5,6]], 3);

-- 测试 `cardinality` 函数
SELECT cardinality(NULL::int[]);
SELECT cardinality('{}'::int[]);
SELECT cardinality(array[1,2,3]);
SELECT cardinality('[2:4]={5,6,7}'::int[]);
SELECT cardinality('{{1,2}}'::int[]);
SELECT cardinality('{{1,2},{3,4},{5,6}}'::int[]);
SELECT cardinality('{{{1,9},{5,6}},{{2,3},{3,4}}}'::int[]);

-- 清理环境