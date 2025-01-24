
-- @testpoint: 创建分区表
-- @owner: jikang

drop table if exists partition_range01;
create table partition_range01(
ID   integer,
name   char(10),
CLASS   varchar(20),
COURSE  char(10),
SCORE    integer
)partition by range(SCORE);

CREATE TABLE p1 PARTITION OF partition_range01
    FOR VALUES FROM (-1) TO (0);
CREATE TABLE p2 PARTITION OF partition_range01
    FOR VALUES FROM (1) TO (60);
CREATE TABLE p3 PARTITION OF partition_range01
    FOR VALUES FROM (61) TO (80);
CREATE TABLE p4 PARTITION OF partition_range01
    FOR VALUES FROM (81) TO (90);
CREATE TABLE p5 PARTITION OF partition_range01
    FOR VALUES FROM (91) TO (101);

insert into partition_range01 values(1,'小明','三班','英语',86),(2,'小红','三班','英语',86),(3,'小胖','三班','英语',86);
insert into partition_range01 values(1,'小明','2班','语文',96),(2,'小红','2班','语文',86),(3,'小胖','2班','语文',86);
insert into partition_range01 values(4,'小明','1班','shuxue',100),(2,'小红','2班','shuxue',86),(3,'小胖','2班','语文',86);
select * from partition_range01;
drop table if exists partition_range01;
