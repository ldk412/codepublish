
-- @testpoint: 一次修改多个列属性
-- @owner: jikang

drop table if exists table_alter_002;
create table table_alter_002
(
    c_id        int,
    c_integer   integer,
    c_real      real,
    c_float     float,
    c_decimal   decimal(38),
    c_numeric   numeric(38),
    c_char      char(50) default null,
    c_varchar   varchar(20),
    c_date      date,
    c_timestamp timestamp
);

ALTER TABLE table_alter_002
    ALTER COLUMN c_id TYPE INT,
    ALTER COLUMN c_char TYPE CHAR(100),
    ALTER COLUMN c_varchar TYPE VARCHAR(22),
    ALTER COLUMN c_numeric TYPE NUMERIC;


SELECT col_description(a.attrelid, a.attnum) as comment,
       format_type(a.atttypid, a.atttypmod)  as type,
       a.attname                             as name,
       a.attnotnull                          as notnull
FROM pg_class as c,
     pg_attribute as a
where c.relname = 'table_alter_002'
  and a.attrelid = c.oid
  and a.attnum > 0;

drop table if exists table_alter_002;
