-- @owner: opentestcase005
-- @date: 2020/8/6
-- @testpoint: 函数参数名无效值测试，以特殊字符@开头，合理报错
-- @modified: modified by opentestcase018 at 2022.09.14:优化期望结果的报错信息
-- @modified: modified by opentestcase016 at 2023.02.11:代码变更，优化期望结果的报错信息


CREATE FUNCTION test_func8(@_1 integer, @_2 integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
/
