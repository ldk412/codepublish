-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例11: 测试构造函数。预期结果：成功
--Step1: 测试make_date和make_time函数
select make_date(2013, 7, 15);
select make_date(-44, 3, 15);
select make_time(8, 20, 0.0);

--Step2: 测试make_date和make_time函数的错误情况
select make_date(2013, 2, 30); -- 应该失败
select make_date(2013, 13, 1); -- 应该失败
select make_date(2013, 11, -1); -- 应该失败
select make_time(10, 55, 100.1); -- 应该失败
select make_time(24, 0, 2.1); -- 应该失败




