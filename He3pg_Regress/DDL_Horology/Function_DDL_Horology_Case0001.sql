-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 1：设置日期格式为 Postgres, MDY
-- 用例描述：设置日期格式为 Postgres, MDY。
-- Step1：设置日期格式
SET DateStyle = 'Postgres, MDY';
-- 预期结果：设置成功，日期格式为 Postgres, MDY


