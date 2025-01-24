-- @testpoint: alter table constraint_clause PARTITION
-- @owner: jikang
--正常
DROP TABLE IF EXISTS al_table_9;
CREATE TABLE al_table_9(c1 int, c2 varchar(32), c3 bigint) PARTITION BY RANGE(c1);
create table p1 partition of al_table_9
    for values from ('0') to ( '100' );
create table p2 partition of al_table_9
    for values from ('101') to ( '200' );
create table p3 partition of al_table_9
    for values from ('201') to ( '300' );
create table p4 partition of al_table_9
    for values from ('301') to ( '400' );
COMMIT;
drop table p1;
truncate table p2;
--defult ''
DROP TABLE IF EXISTS al_table_9;
CREATE TABLE al_table_9(c1 int default null, c2 varchar(32) default '', c3 bigint default null) PARTITION BY RANGE(c1);
create table p1 partition of al_table_9
    for values from ('0') to ( '100' );
create table p2 partition of al_table_9
    for values from ('101') to ( '200' );
create table p3 partition of al_table_9
    for values from ('201') to ( '300' );
create table p4 partition of al_table_9
    for values from ('301') to ( '400' );
INSERT INTO al_table_9 VALUES(50, 'P1', 5000);
INSERT INTO al_table_9 VALUES(150, 'P2', 15000);
INSERT INTO al_table_9 VALUES(250, 'P3', 25000);
INSERT INTO al_table_9 VALUES(350, 'P4', 35000);
COMMIT;
drop table p1;
truncate table p2;
DROP TABLE IF EXISTS al_table_9;
