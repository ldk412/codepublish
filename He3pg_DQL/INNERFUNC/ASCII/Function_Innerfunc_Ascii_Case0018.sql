-- @owner: yuchen
-- @testpoint: 不支持转换两个字段数值，合理报错
select ASCII(power(2,31),9E+10);