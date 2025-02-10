-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试 ISO 8601 替代格式的时间间隔输入，成功
SELECT interval 'P00021015T103020' AS "ISO8601 Basic Format";
SELECT interval 'P0002-10-15T10:30:20' AS "ISO8601 Extended Format";

-- 测试 ISO 8601 替代格式的可选字段，成功
SELECT interval 'P0002' AS "year only";
SELECT interval 'P0002-10' AS "year month";
SELECT interval 'P0002-10-15' AS "year month day";
SELECT interval 'P0002T1S' AS "year only plus time";
SELECT interval 'P0002-10T1S' AS "year month plus time";
SELECT interval 'P0002-10-15T1S' AS "year month day plus time";
SELECT interval 'PT10' AS "hour only";
SELECT interval 'PT10:30' AS "hour minute";