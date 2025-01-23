-- @testpoint:创建函数，指定参数AUTHID DEFINER;成功创建
-- @owner: lvweijie

drop FUNCTION if EXISTS v_testfun9(c_int int);
CREATE FUNCTION v_testfun9 (c_int int) RETURNS int  AS $$
        BEGIN
                RETURN (c_int);
        END;
$$ LANGUAGE plpgsql
STRICT
SECURITY DEFINER;
/
 SELECT  v_testfun9(20);
 drop FUNCTION v_testfun9;
