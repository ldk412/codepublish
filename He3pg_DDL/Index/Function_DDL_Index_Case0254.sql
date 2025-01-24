-- @owner: linruichao
-- @testpoint: 创建多个表，创建相同索引名，合理报错

drop table if exists table_ind_confs_004;
CREATE TABLE table_ind_confs_004 (
     c_id int,
     c_integer integer,
     c_real real,
     c_float float,
     c_double double precision, -- 使用 double precision 替代 int
     c_decimal decimal(38),
     c_number numeric(38),      -- 使用 numeric 替代 number
     c_number1 numeric,         -- 使用 numeric 替代 number
     c_number2 numeric(20,10),  -- 使用 numeric 替代 number
     c_numeric numeric(38),
     c_char char(50) default null,
     c_varchar varchar(20),
     c_varchar2 varchar(4000),  -- 使用 varchar 替代 varchar2
     c_clob text,               -- 使用 text 替代 clob
     c_raw bytea,               -- 使用 bytea 替代 raw
     c_blob bytea,              -- 使用 bytea 替代 blob
     c_timestamp timestamp
);

drop table if exists table_ind_confs_1_004;
CREATE TABLE table_ind_confs_1_004 (
   c_id int,
   c_integer integer,
   c_real real,
   c_float float,
   c_double double precision, -- 使用 double precision 替代 int
   c_decimal decimal(38),
   c_number numeric(38),      -- 使用 numeric 替代 number
   c_number1 numeric,         -- 使用 numeric 替代 number
   c_number2 numeric(20,10),  -- 使用 numeric 替代 number
   c_numeric numeric(38),
   c_char char(50) default null,
   c_varchar varchar(20),
   c_varchar2 varchar(4000),  -- 使用 varchar 替代 varchar2
   c_clob text,               -- 使用 text 替代 clob
   c_raw bytea,               -- 使用 bytea 替代 raw
   c_blob bytea,              -- 使用 bytea 替代 blob
   c_timestamp timestamp
);

drop index  if exists index_ind_confs_004 cascade;
create index index_ind_confs_004  on table_ind_confs_004 (c_id,c_varchar);
create index index_ind_confs_004  on table_ind_confs_004 (c_number1);

drop index if exists index_ind_confs_004 ;
drop index if exists index_ind_confs_004 ;
drop table if exists table_ind_confs_004;
drop table if exists table_ind_confs_1_004;

-- 如果表存在，则删除
DROP TABLE IF EXISTS table_ind_confs_004;
DROP TABLE IF EXISTS table_ind_confs_1_004;