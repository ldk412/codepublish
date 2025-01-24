

-- @testpoint: 改变列的数据类型为blob和clob型，并添加unique约束，合理报错
-- @owner: yuchen


drop table if exists t1;
create table t1(a int);

--expect:成功
ALTER TABLE t1
    ALTER COLUMN a SET DATA TYPE text;
ALTER TABLE t1
    ADD CONSTRAINT constraint_name UNIQUE (a);

--expect:成功
ALTER TABLE t1
    ALTER COLUMN a SET DATA TYPE varchar;
--expect:报错
ALTER TABLE t1
    ADD CONSTRAINT constraint_name UNIQUE (a);


drop table if exists t1;
