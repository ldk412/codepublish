-- @owner: yuchen
-- @testpoint: 参数2给空值
DROP TABLE IF EXISTS type_char;
CREATE TABLE type_char (string1 bytea,string2 bytea);
insert into type_char(string1) values ('abcdeF');
SELECT byteacat(string1,string2) from type_char;
DROP TABLE IF EXISTS type_char;