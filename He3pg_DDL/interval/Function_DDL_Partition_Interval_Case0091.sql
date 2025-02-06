--@owner:huangwei
-- @testpoint: 分区,ALTER TABLE MOVE PARTITION表空间大小不足时合理报错


drop table if exists table1;
drop tablespace if exists mytsp_11;
drop tablespace if exists mytsp_13;

--ERROR: he3pg is not support user define tablespace yet
create tablespace mytsp_11  location 'partition_table_space/mytsp_11';
create tablespace mytsp_13  location 'partition_table_space/mytsp_13';


create table table1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean,
col_6 nchar(30),
col_7 float
)partition by range (col_4);

CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM (MINVALUE) TO ('5020-03-01')
    tablespace mytsp_11;

-- 插入数据将mytsp_11填快满
begin
	for i in 1..452 loop
	  insert into table1(col_4) select date '2020-03-01' + i ;
	end loop;
end;
/

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'mytb001'
ORDER BY c.relname;

-- 将预定义分区在分区mytsp_11的数据（快52k）移动至只有1K大小的表空间mytsp_13
--ERROR: syntax error at or near "move"
alter table table1 move partition table1_p1 tablespace mytsp_13;

drop table if exists table1;
drop tablespace if exists mytsp_11;
drop tablespace if exists mytsp_13;