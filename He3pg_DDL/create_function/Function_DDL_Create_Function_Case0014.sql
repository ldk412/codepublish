-- @testpoint: 函数名称有效值测试，以大写字母开头，按照标识符命令规范,函数创建成功
-- @owner: lvweijie
drop FUNCTION if EXISTS And_func1(integer, integer);
CREATE FUNCTION And_func1(integer, integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
/

SELECT  And_func1(999,1);
drop function And_func1;