-- @owner: opentestcase002
-- @date: 2020-06-18
-- @testpoint: 改变列的数据类型为blob和clob型，并添加unique约束，合理报错
-- @modified: by opentestcase036 2023/03/27 预期变更，修改用例预期

drop table if exists t1;
create table t1(a int);
alter table t1 modify a blob unique;
alter table t1 modify a clob unique;
drop table if exists t1;
