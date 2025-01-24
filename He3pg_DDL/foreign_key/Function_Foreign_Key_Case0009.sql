-- @owner: linruichao
-- @testpoint: 将某一表的数据通过merge into插入到包含外键约束的表中（插入数据不满足外键约束的条件),合理报错

--step1:创建表并在表内插入数据;expect:成功
drop table if exists T,F,FF;
create table T(t1 int primary key);
create table F(f1 int primary key, f2 int references T(t1));
create table FF(f1 int, f2 int);
insert into T values(1),(2);
insert into F values(1,1),(2,2);
insert into FF  values(1,3),(3,3);

--step2:merge into操作将FF表中的数据插入到F表中;expect:失败
merge into F using FF on (F.f1 = FF.f1)
when matched then
update set F.f2 = FF.f2
when not matched then
insert values(FF.f1, FF.f2);

--step3:清理环境;expect:成功
drop table if exists T,F,FF;