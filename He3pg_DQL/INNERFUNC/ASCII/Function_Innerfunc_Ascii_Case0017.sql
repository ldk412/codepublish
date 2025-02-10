-- @owner: yuchen
-- @testpoint: 不支持转换科学计数值，合理报错
select ASCII(9E+10);