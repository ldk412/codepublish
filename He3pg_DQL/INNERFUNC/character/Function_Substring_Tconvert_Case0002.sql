-- @owner: yuchen
-- @testpoint: 函数tconvert(key text, value text，将字符串转换为hstore格式.入参为无效值时，不支持，合理报错

select tconvert(123, bb);
