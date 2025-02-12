-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例12：删除并重新插入不同金额的数据
-- 用例描述：删除表中的数据，并重新插入不同的金额数据，验证插入后的结果。
-- Step1：删除表中数据并插入金额$123.45
DELETE FROM money_data WHERE m='$123.00';
INSERT INTO money_data VALUES ('$123.45');
SELECT * FROM money_data;
-- 预期结果：查询结果为$123.45

-- Step2：删除表中数据并插入金额$123.451
DELETE FROM money_data WHERE m='$123.45';
INSERT INTO money_data VALUES ('$123.451');
SELECT * FROM money_data;
-- 预期结果：查询结果为$123.45

-- Step3：删除表中数据并插入金额$123.454
DELETE FROM money_data WHERE m='$123.451';
INSERT INTO money_data VALUES ('$123.454');
SELECT * FROM money_data;
-- 预期结果：查询结果为$123.45

-- Step4：删除表中数据并插入金额$123.455
DELETE FROM money_data WHERE m='$123.454';
INSERT INTO money_data VALUES ('$123.455');
SELECT * FROM money_data;
-- 预期结果：查询结果为$123.46

-- Step5：删除表中数据并插入金额$123.456
DELETE FROM money_data WHERE m='$123.455';
INSERT INTO money_data VALUES ('$123.456');
SELECT * FROM money_data;
-- 预期结果：查询结果为$123.46

-- Step6：删除表中数据并插入金额$123.459
DELETE FROM money_data WHERE m='$123.456';
INSERT INTO money_data VALUES ('$123.459');
SELECT * FROM money_data;
-- 预期结果：查询结果为$123.46

