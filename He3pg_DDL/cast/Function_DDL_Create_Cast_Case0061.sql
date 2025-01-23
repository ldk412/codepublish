-- @testpoint: 建立显式的i/o转换关系，创建成功
-- @owner: fanfada

--step1:建立显式的i/o转换关系;expect:创建成功
drop cast if exists (text as time without time zone) cascade;
create cast (text as time without time zone) with inout;

--step2:显式调用转换关系;expect:调用成功
select *
from cast('180623' as time without time zone);

--step3:清理环境;expect:清理成功
drop cast if exists (text as time without time zone) cascade;
