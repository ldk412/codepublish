-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;


-- 查询列的最小值，成功
SELECT min(col) FROM enumtest;

-- 查询列的最大值，成功
SELECT max(col) FROM enumtest;

-- 查询列的最大值（带条件），成功
SELECT max(col) FROM enumtest WHERE col < 'green';


