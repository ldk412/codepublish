-- @testpoint: Regress, Function, DDL_Int8
-- @owner: zhangwenlin 
-- 插入空字符串，失败（预期：插入失败，因为空字符串不能转换为int8类型）
-- INSERT INTO INT8_TBL(q1) VALUES ('      ');

-- 插入非数字字符，失败（预期：插入失败，因为非数字字符不能转换为int8类型）
-- INSERT INTO INT8_TBL(q1) VALUES ('xxx');

-- 插入超出int8范围的值，失败（预期：插入失败，因为值超出int8范围）
-- INSERT INTO INT8_TBL(q1) VALUES ('3908203590239580293850293850329485');

-- 插入负数但格式错误的值，失败（预期：插入失败，因为负数格式错误）
-- INSERT INTO INT8_TBL(q1) VALUES ('- 123');

-- 插入包含多余空格的值，失败（预期：插入失败，因为int8字段不接受包含多余空格的值）
-- INSERT INTO INT8_TBL(q1) VALUES ('  345     5');

-- 插入空值，失败（预期：插入失败，因为int8字段不能接受空值）
-- INSERT INTO INT8_TBL(q1) VALUES ('');