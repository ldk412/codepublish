-- @owner: linruichao
-- @testpoint: opclass:操作符类:行存

--建表：行存
DROP TABLE if EXISTS tb1 CASCADE;
CREATE TABLE tb1 (
     c_int INT,
     c_float FLOAT4,
     c_smalldatetime TIMESTAMP,
     c_cidr CIDR,
     c_raw BYTEA,
     c_tsquery TSQUERY,
     c_time TIME,
     c_text TEXT,
     c_tsvector TSVECTOR,
     c_uuid UUID,
     c_point POINT,
     c_timestamp TIMESTAMP,
     c_numeric NUMERIC,
     c_varchar VARCHAR,
     c_bytea BYTEA,
     c_bool BOOL,
     c_circle CIRCLE,
     c_money MONEY,
     c_macaddr MACADDR,
     c_date DATE,
     c_inet INET
);

--建索引指定操作符簇
create index idx_01 on tb1 using btree(c_int int4_ops) ;
create index idx_02 on tb1 using btree(c_float float4_ops) ;
CREATE INDEX idx_03 ON tb1 USING BTREE (c_smalldatetime timestamp_ops);
create index idx_04 on tb1 using btree(c_cidr cidr_ops) ;
CREATE INDEX idx_05 ON tb1 USING BTREE (c_raw bytea_ops);
create index idx_06 on tb1 using btree(c_tsquery tsquery_ops) ;
create index idx_07 on tb1 using btree(c_time time_ops) ;
create index idx_08 on tb1 using btree(c_text text_ops) ;
create index idx_09 on tb1 using btree(c_tsvector tsvector_ops) ;
create index idx_10 on tb1 using btree(c_uuid uuid_ops) ;
create index idx_11 on tb1 using gist(c_point point_ops) ;
create index idx_12 on tb1 using btree(c_timestamp timestamp_ops) ;
create index idx_13 on tb1 using btree(c_numeric numeric_ops) ;
create index idx_14 on tb1 using btree(c_varchar varchar_ops) ;
create index idx_15 on tb1 using btree(c_bytea bytea_ops) ;
create index idx_16 on tb1 using btree(c_bool bool_ops) ;
create index idx_17 on tb1 using gist(c_circle circle_ops) ;
create index idx_18 on tb1 using btree(c_money money_ops) ;
create index idx_19 on tb1 using btree(c_macaddr macaddr_ops) ;
create index idx_21 on tb1 using btree(c_inet inet_ops) ;
select relname from pg_class where relname like 'idx_%' order by relname;


--行存临时表
DROP TABLE if EXISTS tb1 CASCADE;
create temporary table tb1(
    c_int int,
    c_float float4,
    c_smalldatetime timestamp,
    c_cidr cidr,
    c_raw bytea,
    c_tsquery tsquery,
    c_time time,
    c_text text,
    c_tsvector tsvector,
    c_uuid uuid,
    c_point point,
    c_timestamp timestamp,
    c_numeric numeric,
    c_varchar varchar,
    c_bytea bytea,
    c_bool bool,
    c_circle circle,
    c_money money,
    c_macaddr macaddr,
    c_date date,
    c_inet inet
);

--建索引指定操作符簇
create index idx_01 on tb1 using btree(c_int int4_ops) ;
create index idx_02 on tb1 using btree(c_float float4_ops) ;
create index idx_03 on tb1 using btree(c_smalldatetime timestamp_ops) ;
create index idx_04 on tb1 using btree(c_cidr cidr_ops) ;
create index idx_05 on tb1 using btree(c_raw bytea_ops) ;
create index idx_06 on tb1 using btree(c_tsquery tsquery_ops) ;
create index idx_07 on tb1 using btree(c_time time_ops) ;
create index idx_08 on tb1 using btree(c_text text_ops) ;
create index idx_09 on tb1 using btree(c_tsvector tsvector_ops) ;
create index idx_10 on tb1 using btree(c_uuid uuid_ops) ;
create index idx_11 on tb1 using gist(c_point point_ops) ;
create index idx_12 on tb1 using btree(c_timestamp timestamp_ops) ;
create index idx_13 on tb1 using btree(c_numeric numeric_ops) ;
create index idx_14 on tb1 using btree(c_varchar varchar_ops) ;
create index idx_15 on tb1 using btree(c_bytea bytea_ops) ;
create index idx_16 on tb1 using btree(c_bool bool_ops) ;
create index idx_17 on tb1 using gist(c_circle circle_ops) ;
create index idx_18 on tb1 using btree(c_money money_ops) ;
create index idx_19 on tb1 using btree(c_macaddr macaddr_ops) ;
create index idx_21 on tb1 using btree(c_inet inet_ops) ;
select relname from pg_class where relname like 'idx_%' order by relname;