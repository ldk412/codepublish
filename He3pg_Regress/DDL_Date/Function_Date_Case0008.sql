-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;



-- 测试无限日期，成功
SELECT 'infinity'::date, '-infinity'::date;

-- 测试无限日期的比较，成功
SELECT 'infinity'::date > 'today'::date AS t; -- true
SELECT '-infinity'::date < 'today'::date AS t; -- true