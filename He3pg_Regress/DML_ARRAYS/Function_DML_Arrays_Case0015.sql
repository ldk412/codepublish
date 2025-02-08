-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 测试 `array_fill` 函数
SELECT array_fill(null::integer, array[3,3],array[2,2]);
SELECT array_fill(null::integer, array[3,3]);
SELECT array_fill(null::text, array[3,3],array[2,2]);
SELECT array_fill(null::text, array[3,3]);
SELECT array_fill(7, array[3,3],array[2,2]);
SELECT array_fill(7, array[3,3]);
SELECT array_fill('juhu'::text, array[3,3],array[2,2]);
SELECT array_fill('juhu'::text, array[3,3]);
SELECT a, a = '{}' AS is_eq, array_dims(a)
  FROM (SELECT array_fill(42, array[0]) AS a) ss;
SELECT a, a = '{}' AS is_eq, array_dims(a)
  FROM (SELECT array_fill(42, '{}') AS a) ss;
SELECT a, a = '{}' AS is_eq, array_dims(a)
  FROM (SELECT array_fill(42, '{}', '{}') AS a) ss;

-- 清理环境