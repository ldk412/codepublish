-- @owner: yuchen
-- @testpoint: 不支持嵌套函数，合理报错
select ASCII(ASCII(1));