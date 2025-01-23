-- @testpoint:创建函数指定参数模式是INOUT，proargtypes字段显示参数的数据类型;成功创建
-- @owner: lvweijie
drop FUNCTION if EXISTS w_testfunb;
CREATE FUNCTION w_testfunb (c_int INOUT int )  RETURNS int  AS $$
        BEGIN
                 c_int := c_int;
                 RETURN;
        END;
$$ LANGUAGE plpgsql;
/

select proname,proargtypes from pg_proc where proname='w_testfunb';
drop FUNCTION  w_testfunb;