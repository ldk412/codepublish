-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例6: 检查日期范围的上下限。预期结果：成功
SELECT date '4714-11-24 BC';
SELECT date '4714-11-23 BC';  -- out of range
SELECT date '5874897-12-31';
SELECT date '5874898-01-01';  -- out of range

