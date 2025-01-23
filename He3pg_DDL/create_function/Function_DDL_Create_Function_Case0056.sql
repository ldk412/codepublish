-- @testpoint: 创建函数指定参数的数据类型，遍历整数类型，参数均为IN模式
-- @owner: lvweijie
DROP FUNCTION IF EXISTS h_testfun3 (c_TINYINT SMALLINT, c_SMALLINT SMALLINT, c_INTEGER INTEGER, c_BINARY_INTEGER INTEGER, c_BIGINT BIGINT);
CREATE FUNCTION h_testfun3 (c_TINYINT SMALLINT, c_SMALLINT SMALLINT, c_INTEGER INTEGER, c_BINARY_INTEGER INTEGER, c_BIGINT BIGINT) RETURNS INTEGER AS $$
BEGIN
    RETURN c_TINYINT + c_SMALLINT + c_INTEGER + c_BINARY_INTEGER + c_BIGINT;
END;
$$ LANGUAGE plpgsql;
/
--proallargtypes字段为空
select proargnames,proallargtypes from pg_proc where proname='h_testfun3';
drop function  h_testfun3;