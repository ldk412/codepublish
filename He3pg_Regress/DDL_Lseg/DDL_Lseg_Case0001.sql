-- @testpoint: Regress, Function, Lseg
-- @owner: chenxumei

-- 测试用例1：创建LSEG_TBL表并插入数据
-- 用例描述：创建一个名为LSEG_TBL的表，包含一个lseg类型的字段s，并插入不同格式的数据
-- Step1：创建表
CREATE TABLE LSEG_TBL (s lseg);
-- Step2：插入有效数据
INSERT INTO LSEG_TBL VALUES ('[(1,2),(3,4)]');
INSERT INTO LSEG_TBL VALUES ('(0,0),(6,6)');
INSERT INTO LSEG_TBL VALUES ('10,-10 ,-3,-4');
INSERT INTO LSEG_TBL VALUES ('[-1e6,2e2,3e5, -4e1]');
-- Step3：插入无效数据（用于测试解析器）
INSERT INTO LSEG_TBL VALUES ('(11,22,33,44)'); -- invalid
INSERT INTO LSEG_TBL VALUES ('(3asdf,2 ,3,4r2)'); -- invalid
INSERT INTO LSEG_TBL VALUES ('[1,2,3, 4'); -- invalid
INSERT INTO LSEG_TBL VALUES ('[(,2),(3,4)]'); -- invalid
INSERT INTO LSEG_TBL VALUES ('[(1,2),(3,4)]'); -- valid
-- 预期结果：有效数据插入成功，无效数据插入失败并报错

