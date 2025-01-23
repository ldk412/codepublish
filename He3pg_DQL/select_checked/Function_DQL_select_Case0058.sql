
-- @testpoint: rownum与order by 结合使用
-- @owner: yuchen

--step1:创建表样并插入数据;expect:成功
drop table if exists test01;
create table test01(a int,b varchar(20));
insert into test01 values(1,'huanhuan'),(1,'ningpin'),(1,'huafei'),(2,'wulanala'),(2,'yurao'),(3,'guojunwang'),(3,'liulianzi');

--step2:rownum与order by 结合使用;expect:成功
select a,b from test01 where rownum<=5 order by b;
select a,b from test01 where rownum<=7 order by b;

--step3:清理环境;expect:成功
drop table test01;
