

-- @testpoint: 匿名块case...when中使用abort，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_046;
create table t_abort_046(id int);
--step2:匿名块case...when;expect:失败
declare
p1 int := 6;
begin
case
when  p1 <5  then insert into t_abort_046 values(p1);
commit;
else  insert into t_abort_046 values(p1+1);
abort;
end case;
end;
/
--step3:环境清理;expect:成功
drop table t_abort_046;
