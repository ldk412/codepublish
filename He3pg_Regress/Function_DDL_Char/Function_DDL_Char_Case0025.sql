-- @testpoint: Regress, Function, DDL_Char
-- @owner: lidiankun

--测试用例25: 测试 char 类型的多字节字符截断（大小写敏感）。预期结果：成功
--Step 1: 创建测试表
--（无需重复创建表和插入数据，直接使用测试用例22中的表）

--Step 2: 插入超过长度限制的多字节字符数据
INSERT INTO CHAR_TBL (f1) VALUES ('Äbc'); -- 超过长度限制，应被截断
INSERT INTO CHAR_TBL (f1) VALUES ('äbc'); -- 超过长度限制，应被截断



