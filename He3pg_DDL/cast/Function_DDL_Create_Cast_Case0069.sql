-- @testpoint: assignment转换i/o关系存在，系统表pg_cast中查看其转换关系属性与系统表相符
-- @owner: fanfada

--step1:建立assignment的i/o转换关系;expect:创建成功
drop cast if exists (text as time with time zone) cascade;
create cast (text as time with time zone) with inout as assignment;

--step2:系统表pg_cast中查看;expect:castcontext为a, castmethod字段为i
select castcontext, castmethod, castfunc
from pg_cast
where castsource = 25
  and casttarget = 1266;

--step3:清理环境;expect:清理成功
drop cast if exists (text as time with time zone) cascade;
