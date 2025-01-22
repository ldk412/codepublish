-- @owner: opentestcase005
-- @date: 2020/8/6
-- @testpoint: 函数名称有效值测试，以大写字母开头，按照标识符命令规范应该报错
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop FUNCTION if EXISTS And_func1(integer, integer);
CREATE FUNCTION And_func1(integer, integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
/

call  And_func1(999,1);
drop function And_func1;