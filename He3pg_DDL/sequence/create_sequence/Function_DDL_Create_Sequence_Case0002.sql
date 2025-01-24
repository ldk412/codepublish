-- @owner:ruanxiaodong
-- @testpoint: 序列名与同一模式下的对象名相同，合理报错
--testpoint1:建表
drop table if exists test_t1;
create table test_t1
(
    id int
);
--创建序列，序列名与同一模式下的表名相同，合理报错
create sequence test_t1;
--删表
drop table test_t1;
--testpoint2:序列名相同，合理报错
drop sequence if exists test_t2;
create sequence test_t2;
--再次创建同名序列
create sequence test_t2;
--删除序列
drop sequence test_t2;
--testpoint3:序列名与视图名相同，合理报错
create view test_myView as
select *
from pg_tablespace
where spcname = 'pg_default';
--创建序列,已存在：合理报错
create sequence test_myView;
--删除序列
drop view test_myView;
--testpoint4:序列名与索引名相同，合理报错
--建表
drop table if exists ship_mode_t1;
create table ship_mode_t1
(
    SM_SHIP_MODE_SK INTEGER  not null,
    SM_SHIP_MODE_ID CHAR(16) not null,
    SM_TYPE         CHAR(30),
    SM_CODE         CHAR(10),
    SM_CARRIER      CHAR(20),
    SM_CONTRACT     CHAR(20)
);
--在表ship_mode_t1上的SM_SHIP_MODE_SK字段上创建唯一索引
create unique index ds_ship_mode_t1_index1 on ship_mode_t1 (SM_SHIP_MODE_SK);
--创建于索引名同名的序列
create sequence ds_ship_mode_t1_index1;
--删除表
drop table ship_mode_t1;
--testpoint5:序列名与用户名相同
--创建用户
drop user if exists test_user1;
create user test_user1 password 'Xiaxia@123';
--创建同名序列，创建成功
drop sequence if exists test_user1;
create sequence test_user1;
--查询序列信息
select * from information_schema.sequences where sequence_name = 'test_user1';
--删除用户
drop user test_user1;
--删除序列
drop sequence test_user1;