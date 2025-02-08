-- @testpoint: Regress, Function, Macaddr
-- @owner: chenxumei

-- 测试用例1：创建macaddr_data表并插入数据
-- 用例描述：创建一个名为macaddr_data的表，包含一个macaddr类型的字段b，并插入不同格式的数据。
-- Step1：创建表
CREATE TABLE macaddr_data (a int, b macaddr);
-- Step2：插入有效数据
INSERT INTO macaddr_data VALUES (1, '08:00:2b:01:02:03');
INSERT INTO macaddr_data VALUES (2, '08-00-2b-01-02-03');
INSERT INTO macaddr_data VALUES (3, '08002b:010203');
INSERT INTO macaddr_data VALUES (4, '08002b-010203');
INSERT INTO macaddr_data VALUES (5, '0800.2b01.0203');
INSERT INTO macaddr_data VALUES (6, '0800-2b01-0203');
INSERT INTO macaddr_data VALUES (7, '08002b010203');
-- Step3：插入无效数据
INSERT INTO macaddr_data VALUES (8, '0800:2b01:0203'); -- invalid
INSERT INTO macaddr_data VALUES (9, 'not even close'); -- invalid
-- Step4：插入更多有效数据
INSERT INTO macaddr_data VALUES (10, '08:00:2b:01:02:04');
INSERT INTO macaddr_data VALUES (11, '08:00:2b:01:02:02');
INSERT INTO macaddr_data VALUES (12, '08:00:2a:01:02:03');
INSERT INTO macaddr_data VALUES (13, '08:00:2c:01:02:03');
INSERT INTO macaddr_data VALUES (14, '08:00:2a:01:02:04');
-- 预期结果：有效数据插入成功，无效数据插入失败并报错

