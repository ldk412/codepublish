-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例16: 测试 char 类型的索引清理。预期结果：成功
--Step 1: 删除索引
DROP INDEX char_idx;

--Step 2: 删除表
DROP TABLE CHAR_TBL;


