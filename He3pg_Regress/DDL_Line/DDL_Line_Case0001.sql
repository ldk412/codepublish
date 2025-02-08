-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例1：创建LINE_TBL表并插入数据
-- 用例描述：创建一个名为LINE_TBL的表，包含一个line类型的字段s，并插入不同格式的数据。
-- Step1：创建表
CREATE TABLE LINE_TBL (s line);
-- Step2：插入有效数据
INSERT INTO LINE_TBL VALUES ('{1,-1,1}');
INSERT INTO LINE_TBL VALUES ('(0,0),(6,6)');
INSERT INTO LINE_TBL VALUES ('10,-10 ,-5,-4');
INSERT INTO LINE_TBL VALUES ('[(1,0),(1,0)]');
-- Step3：插入无效数据（用于测试解析器）
INSERT INTO LINE_TBL VALUES ('[-1e6,2e2,3e5, -4e1]'); -- invalid
INSERT INTO LINE_TBL VALUES ('(11,22,33,44)'); -- invalid
INSERT INTO LINE_TBL VALUES ('{0,0,1}'); -- invalid
INSERT INTO LINE_TBL VALUES ('(3asdf,2 ,3,4r2)'); -- invalid
INSERT INTO LINE_TBL VALUES ('[1,2,3, 4'); -- invalid
INSERT INTO LINE_TBL VALUES ('[(,2),(3,4)]'); -- invalid
INSERT INTO LINE_TBL VALUES ('[(1,2),(3,4)]'); -- valid
-- Step4：插入特殊场景数据
INSERT INTO LINE_TBL VALUES ('[(1,3),(2,3)]'); -- horizontal line
INSERT INTO LINE_TBL VALUES ('[(3,1),(3,2)]'); -- vertical line
-- 预期结果：有效数据插入成功，无效数据插入失败并报错

