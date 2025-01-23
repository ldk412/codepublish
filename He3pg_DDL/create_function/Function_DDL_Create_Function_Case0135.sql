-- @testpoint:创建函数，指定参数是OUT模式，添加returns子句，返回数据类型与出参定义的数据类型一致
-- @owner: lvweijie
drop FUNCTION if EXISTS x1_testfun;
CREATE FUNCTION x1_testfun (c_int  OUT integer) returns integer   AS $$
        BEGIN
                c_int := c_int;
                RETURN;
        END;
$$ LANGUAGE plpgsql;
/

drop FUNCTION x1_testfun;