-- @testpoint: alter table partition_clauses  枚举分区表插入'',合理报错
-- @owner: jikang
drop table if exists alter_table_tb004;
create table alter_table_tb004
(c1 int PRIMARY KEY,
c2 bigint,
c3 varchar(20)
) PARTITION BY RANGE (c1);
create table p1 partition of alter_table_tb004
    for values from ('0') to ( '25' );
create table p2 partition of alter_table_tb004
    for values from ('26') to ( '50' );
create table p3 partition of alter_table_tb004
    for values from ('51') to ( '75' );
create table p4 partition of alter_table_tb004
    for values from ('76') to ( '100' );
insert into alter_table_tb004 values('11',null,'sss');
insert into alter_table_tb004 values('31',66,'');
insert into alter_table_tb004 values('41',66,null);
insert into alter_table_tb004 values('51',66,'null');
insert into alter_table_tb004 values('61',66,'cc');

--error
-- alter table alter_table_tb004  ADD PARTITION p5 for values less than(' ') ;
create table p5 partition of alter_table_tb004
    for values from ('101') to ( ' ' );

insert into alter_table_tb004 values('21','','bb');
insert into alter_table_tb004 values('21','','ss');
insert into alter_table_tb004 values('81','','');

--error
drop table p5 ;
alter table alter_table_tb004 alter column c1 type varchar(20),
 alter column c1 set DEFAULT 'we';

SELECT COUNT(*) FROM alter_table_tb004 PARTITION ;
SELECT COUNT(*) FROM alter_table_tb004 PARTITION (p3);
drop table if exists alter_table_tb004;
