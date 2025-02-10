-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试用例：输入ISO 8601 4.4.2.2 "Alternative Format"
-- 预期：成功
SET IntervalStyle to postgres;
select  interval 'P00021015T103020'       AS "ISO8601 Basic Format",
    interval 'P0002-10-15T10:30:20'   AS "ISO8601 Extended Format";