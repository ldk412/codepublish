

-- @testpoint: 在创建unique约束之后，向表中插入相同的数据，合理报错
-- @owner: yuchen

drop table if exists t1;
create table t1(a int);
alter table t1 add constraint studentkey primary key(a);
alter table t1 add constraint unkey  unique (a);
--expect:成功
insert into t1 values(1);
--expect:失败
insert into t1 values(1);
drop table if exists t1;
