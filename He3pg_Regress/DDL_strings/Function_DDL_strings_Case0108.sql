-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- --检查环境
DROP TABLE if exists toasttest;
-- 测试 substr 函数（bytea 类型），成功
CREATE TABLE toasttest(f1 bytea);
INSERT INTO toasttest VALUES(decode(repeat('1234567890',10000),'escape'));
INSERT INTO toasttest VALUES(decode(repeat('1234567890',10000),'escape'));
ALTER TABLE toasttest ALTER COLUMN f1 SET STORAGE EXTERNAL;
INSERT INTO toasttest VALUES(decode(repeat('1234567890',10000),'escape'));
INSERT INTO toasttest VALUES(decode(repeat('1234567890',10000),'escape'));

SELECT substr(f1, 99995, 10) FROM toasttest;
-- 预期结果：
-- 567890
-- 567890
-- 567890
-- 567890

--清理资源
DROP TABLE toasttest;