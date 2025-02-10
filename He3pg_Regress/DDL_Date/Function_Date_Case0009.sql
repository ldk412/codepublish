-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;



-- 使用`make_date`构造日期，成功
SELECT make_date(2013, 7, 15);

-- 使用`make_time`构造时间，成功
SELECT make_time(8, 20, 0.0);


