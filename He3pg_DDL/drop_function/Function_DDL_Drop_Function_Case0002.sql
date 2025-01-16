--  @testpoint:删除存在的函数添加IF EXISTS 子句并且添加函数参数，执行删除操作
drop function if exists u_testfun66(c_int int);
create function u_testfun66(inout c_int int) returns int as
$$
begin
    --     return (c_int);
    c_int := c_int + 1;
end;
$$ language plpgsql;
/
select proname
from pg_proc
where proname = 'u_testfun66';

select u_testfun66(5);
-- 输出 6

--添加IF EXISTS 子句并且添加函数参数，删除已存在的函数
drop function if exists u_testfun66(c_int int);