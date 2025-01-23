

-- @testpoint: 匿名块中for循环使用abort,合理报错
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_047;
create table t_abort_047(id int);
--step2:匿名块中for循环;expect:失败
declare
begin
for i in 0..9 loop
        insert into t_abort_047 values (i);
        if i % 2 = 0 then
            commit;
        else
            abort;
        end if;
    end loop;
end;
/
--step3:环境清理;expect:成功
drop table  t_abort_047;
