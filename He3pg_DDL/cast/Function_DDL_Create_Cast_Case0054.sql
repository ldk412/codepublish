

-- @testpoint: 建立assignment的二进制强转关系，查看对应系统表参数与创建关系一致

--step1:二进制强转关系;expect:建立成功
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function as assignment;

--step2:建行存表;expect:建表成功
drop table if exists t_create_cast_0054 cascade;
create table t_create_cast_0054(i reltime);

--step3:系统表pg_cast中查看;expect:castcontext为a, castmethod字段为b, castfunc为0
select castcontext, castmethod, castfunc from pg_cast where castsource= 702 and casttarget = 703;

--step4:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
drop table if exists t_create_cast_0054;
