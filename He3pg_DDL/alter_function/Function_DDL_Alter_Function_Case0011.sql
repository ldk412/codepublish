-- @owner chenyingrui
--  @testpoint:创建一个执行规则为VOLATILE的函数

drop FUNCTION if EXISTS u_testfun44(c_int int);
CREATE FUNCTION u_testfun44 (c_int int) RETURNS int  AS $$
        BEGIN
                RETURN (c_int);
        END;
$$ LANGUAGE plpgsql VOLATILE;
/

select u_testfun44(87);
drop FUNCTION u_testfun44;