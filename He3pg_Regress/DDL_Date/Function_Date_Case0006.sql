-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;



-- 提取纪元时间戳，成功
SELECT EXTRACT(EPOCH FROM DATE '1970-01-01'); -- 0

-- 提取世纪，成功
SELECT EXTRACT(CENTURY FROM DATE '2001-01-01'); -- 21

-- 提取千年，成功
SELECT EXTRACT(MILLENNIUM FROM DATE '2001-01-01'); -- 3

-- 提取年代，成功
SELECT EXTRACT(DECADE FROM DATE '1994-12-25'); -- 199