
-- @testpoint: alter table 修改有空值的列为not null,合理报错
-- @owner: jikang
drop table if exists table_alter_001;
create table table_alter_001
(
    c1 int,
    c2 bigint,
    c3 varchar(20)
);
insert into table_alter_001 values('11',null,'sss');
insert into table_alter_001 values('21',null,'sss');
insert into table_alter_001 values('31',66,'');
insert into table_alter_001 values('41',66,null);

-- alter table table_alter_001 modify c3 varchar(50);
ALTER TABLE table_alter_001 ALTER COLUMN c3 TYPE VARCHAR(50);

-- alter table table_alter_001 modify c3 not null;
ALTER TABLE table_alter_001 ALTER COLUMN c3 SET NOT NULL;

insert into table_alter_001 values('',null,'');

ALTER TABLE table_alter_001 ALTER COLUMN c2 TYPE VARCHAR(60);

ALTER TABLE table_alter_001 ALTER COLUMN c1 TYPE VARCHAR(60);

drop table if exists table_alter_001;
