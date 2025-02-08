-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例20: 测试 char 类型的多字节字符截断。预期结果：成功
--Step 1: 创建测试表
DROP TABLE IF EXISTS CHAR_TBL;
CREATE TABLE CHAR_TBL(f1 char(3));

--Step 2: 插入超过长度限制的多字节字符数据
--INSERT INTO CHAR_TBL (f1) VALUES ('€abc'); -- 超过长度限制，应被截断



