

-- @testpoint: 存在约束为unique的列再一次被修改为约束unique，合理报错
-- @owner: yuchen

drop table if exists tab2;
create table tab2(
c_id int, c_integer integer,
c_real real,c_float float, c_cdouble int,
c_decimal decimal(38),c_decimal1 decimal,
c_numeric1 numeric(38),c_numeric2 numeric,c_numeric3 numeric(20,10),c_numeric4 numeric(38),
c_char char(50) default null, c_varchar1 varchar(20), c_varchar2 varchar(4000),
c_text text,
c_raw bit(20),c_blob text
);
alter table tab2   add constraint un2 unique (c_real );
--expect:报错
alter table tab2   add constraint un2 unique (c_real );
drop table if exists tab2;
