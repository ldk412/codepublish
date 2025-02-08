-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例1：创建money_data表并插入初始金额数据
-- 用例描述：创建一个名为money_data的表，其中包含一个money类型的字段m，并插入初始金额值'123'。
-- Step1：创建表
CREATE TABLE money_data (m money);
-- Step2：插入初始金额数据
INSERT INTO money_data VALUES ('123');
-- 预期结果：表创建成功，数据插入成功

