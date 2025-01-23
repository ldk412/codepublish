-- @owner: linruichao
-- @testpoint: 创建临时表使用concurrently创建索引

-- Drop the table if it exists
DROP TABLE IF EXISTS table_ind_confs_003;

-- Create the table
CREATE TABLE table_ind_confs_003 (
     c_id int,
     c_integer integer,
     c_real real,
     c_float float,
     c_double double precision,
     c_decimal decimal(38),
     c_number numeric(38),
     c_number1 numeric,
     c_number2 numeric(20,10),
     c_numeric numeric(38),
     c_char char(50) default null,
     c_varchar varchar(20),
     c_varchar2 varchar(4000),
     c_clob text,
     c_raw bytea,
     c_blob bytea,
     c_timestamp timestamp
);

-- Create the first index
CREATE INDEX index_ind_confs_003_1 ON table_ind_confs_003 (c_id, c_varchar);

-- Create the second index with a different name
CREATE INDEX index_ind_confs_003_2 ON table_ind_confs_003 (c_number1);

-- Drop the table (cleanup)
DROP TABLE IF EXISTS table_ind_confs_003;