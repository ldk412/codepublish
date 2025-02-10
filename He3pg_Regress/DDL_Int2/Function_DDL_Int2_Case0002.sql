-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例2：插入有效整数值
-- 用例描述：向表INT2_TBL中插入有效整数值。
-- Step1：插入有效整数值
INSERT INTO INT2_TBL(f1) VALUES ('0   ');
INSERT INTO INT2_TBL(f1) VALUES ('  1234 ');
INSERT INTO INT2_TBL(f1) VALUES ('    -1234');
INSERT INTO INT2_TBL(f1) VALUES ('32767');
INSERT INTO INT2_TBL(f1) VALUES ('-32767');
-- 预期结果：所有插入的数据均能成功插入
测试用例3：插入无效整数值（预期失败）

