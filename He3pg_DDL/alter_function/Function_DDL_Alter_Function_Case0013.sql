-- @owner chenyingrui
-- @testpoint:修改函数的cost参数为合理数值

--创建函数指定cost是100
drop FUNCTION if EXISTS test_func1(integer,integer);
CREATE FUNCTION test_func1(integer,integer) RETURNS integer
AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT
    cost 100;
/

--修改函数的cost是150,执行成功
ALTER FUNCTION test_func1(integer,integer) cost 150;


drop function test_func1(integer,integer);