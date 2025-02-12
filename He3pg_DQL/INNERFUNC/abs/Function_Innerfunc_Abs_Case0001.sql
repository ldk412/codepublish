-- @owner: yuchen
-- @testpoint: 输入参数为比较表达式，不支持，合理报错
select abs(1=2) as result;
select abs(1>2) as result;
select abs(1<2) as result;
