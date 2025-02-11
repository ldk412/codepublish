-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- --检查环境
DROP TABLE if exists toasttest;
-- 测试 substr 函数（压缩数据），成功
CREATE TABLE toasttest(f1 text);
INSERT INTO toasttest VALUES(repeat('1234567890',10000));
INSERT INTO toasttest VALUES(repeat('1234567890',10000));
ALTER TABLE toasttest ALTER COLUMN f1 SET STORAGE EXTERNAL;
INSERT INTO toasttest VALUES(repeat('1234567890',10000));
INSERT INTO toasttest VALUES(repeat('1234567890',10000));


SELECT substr(f1, 99995, 10) FROM toasttest;
-- 预期结果：
-- 567890
-- 567890
-- 567890
-- 567890

--清理资源
DROP TABLE toasttest;