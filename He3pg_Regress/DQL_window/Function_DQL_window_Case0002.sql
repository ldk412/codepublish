-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例1：创建临时表，成功

-- SQL语句
CREATE TEMPORARY TABLE empsalary (
    depname varchar,
    empno bigint,
    salary int,
    enroll_date date
);

-- 预期结果：执行成功