-- @testpoint: create table时复制整个表结构
-- @owner: jikang
drop table if exists test;
drop table if exists tb_1;
create table test(
id              numeric(7) CONSTRAINT s_longtext_id_nn NOT NULL,
use_filename    VARCHAR(20) default 'upgrade',
filename        VARCHAR(255) default null,
text            VARCHAR(2000)
);
create table tb_1 as select * from test;
drop table if exists test;
drop table if exists tb_1;
