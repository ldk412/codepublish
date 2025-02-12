-- @owner: yuchen
-- @testpoint: 没有参数，合理报错
DROP TABLE IF EXISTS type_char;
CREATE TABLE type_char (string1 bytea,string2 bytea);
insert into type_char values ('abcdeF','0123456789');
SELECT byteacat() from type_char;
DROP TABLE IF EXISTS type_char;