-- @owner: yuchen
-- @testpoint: 1，成功,小数不支持，合理报错
DROP TABLE IF EXISTS type_char;
CREATE TABLE type_char (string1 text);
insert into type_char values ('abcdeF kk');
SELECT repeat(string1,1) from type_char;
--不支持，合理报错
SELECT repeat(string1,1.1) from type_char;
DROP TABLE IF EXISTS type_char;