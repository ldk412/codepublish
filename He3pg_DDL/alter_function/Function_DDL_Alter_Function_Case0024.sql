-- @owner chenyingrui
-- @testpoint:修改函数名称-修改为原名

--创建函数名为u_testfun5的函数
drop FUNCTION if EXISTS u_testfun5(c_int int);
CREATE FUNCTION u_testfun5 (c_int int) RETURNS int  AS $$
BEGIN
RETURN (c_int);
END;
$$ LANGUAGE plpgsql
STRICT;
/
select proargnames,proname from pg_proc where proname='u_testfun5';

--修改函数名u_testfun5为 u_testfun5, 合理报错:function u_testfun5(integer) already exists in schema "public"
ALTER FUNCTION u_testfun5(c_int int) rename to u_testfun5;

select proargnames,proname from pg_proc where proname='u_testfun5';
drop FUNCTION u_testfun5;