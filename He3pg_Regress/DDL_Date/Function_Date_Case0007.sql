-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;


-- 截断到千年，成功
SELECT DATE_TRUNC('MILLENNIUM', DATE '1970-03-20'); -- 1001-01-01

-- 截断到世纪，成功
SELECT DATE_TRUNC('CENTURY', DATE '1970-03-20'); -- 1901-01-01

-- 截断到年代，成功
SELECT DATE_TRUNC('DECADE', DATE '1993-12-25'); -- 1990-01-01