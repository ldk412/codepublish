-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例8: 测试 char 类型的无效输入处理。预期结果：失败
--Step 1: 创建测试表
CREATE TABLE CHAR_TBL(f1 char);

--Step 2: 插入无效的 char 数据
INSERT INTO CHAR_TBL (f1) VALUES (NULL);




