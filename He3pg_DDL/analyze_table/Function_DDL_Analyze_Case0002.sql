-- @testpoint: ANALYZE TABLE (表的多列统计信息)
-- @owner: fanfada


drop table if exists analyze_001;
create table analyze_001
(
    c_id int,
    name varchar(10),
    time date
);
insert into analyze_001 values (1, 'm', to_date('2018', 'yyyy'));
insert into analyze_001 values (2, 'mm', to_date('2018', 'yyyy'));
insert into analyze_001 values (3, 'mmm', to_date('2018', 'yyyy'));
insert into analyze_001 values (4, 'mmmm', to_date('2018', 'yyyy'));

select c_id, name from analyze_001 order by c_id;

analyze analyze_001  (c_id, name);

select * from pg_statistic where starelid = (select oid from pg_class where relname = 'analyze_001');

analyze analyze_001;

drop table if exists analyze_001;
