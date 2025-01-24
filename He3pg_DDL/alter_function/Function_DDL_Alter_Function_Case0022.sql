-- @owner chenyingrui
-- @testpoint:修改函数权限为SECURITY DEFINER

drop FUNCTION if EXISTS v_testfun6(c_int int);
CREATE FUNCTION v_testfun6 (c_int int) RETURNS int  AS $$
BEGIN
    RETURN (c_int);
END;
$$ LANGUAGE plpgsql
    STRICT;
/

--修改函数权限是SECURITY DEFINER:执行成功
alter function v_testfun6 (c_int int) SECURITY DEFINER;

drop function  v_testfun6(c_int int);