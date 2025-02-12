-- @owner: yuchen
-- @testpoint: 提取字符为0或者负数，成功；小数，不支持，合理报错
DROP TABLE IF EXISTS type_char;
CREATE TABLE type_char (string1 char(100));
insert into type_char values ('jfkfkd');
--成功
SELECT substrb(string1,1,0) from type_char;
SELECT substrb(string1,1,-1) from type_char;
--不支持，合理报错
SELECT substrb(string1,1,2.5) from type_char;
DROP TABLE IF EXISTS type_char;