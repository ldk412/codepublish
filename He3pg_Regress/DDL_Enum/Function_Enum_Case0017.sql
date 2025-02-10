-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;


-- 使用`<>`操作符查询并排序，成功
SELECT * FROM enumtest WHERE col <> 'orange' ORDER BY col;


