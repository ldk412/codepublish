-- @owner: @haomeng802
-- @date: 2023/1/16
-- @testpoint: 列存表外层having引用子链接中的目标列


--step1:创建列存表,插入数据;expect:成功
drop table if exists t_column_table_0286;
create table t_column_table_0286(a1 int, b1 int, c1 int, d1 int,e1 text,f1 date) with (orientation=column) ;

insert into t_column_table_0286 values
(1, 1, 1, 1,'A10Z','2000-03-01'),
(1, 1, 1, 2,'A1Z' ,'2000-03-02'),
(1, 1, 2, 1,'A11Z','2000-03-05'),
(1, 1, 2, 2,'A2Z' ,'2000-03-04'),
(1, 2, 1, 1,'A13Z','2000-03-05'),
(1, 2, 1, 2,'A3Z' ,'2000-03-19'),
(1, 2, 2, 1,'A15Z','2000-03-05'),
(1, 2, 2, 2,'A4Z' ,'2000-03-19'),
(1, 3, 3, 3,'A10Z','2000-03-05'),
(2, 5, 5, 5,'A5Z' ,'2000-03-10'),
(2, NULL, 6, 6,null,'2000-04-01'),
(2, 6, NULL, 6,'A15Z','2000-05-01'),
(null, 6, 6, NULL,'A6Z','2000-03-11'),
(2, NULL, NULL, 7,'A5Z','2000-03-02'),
(2, NULL, 7, NULL,'A7Z','2000-03-03'),
(2, 7, NULL, NULL,'A10Z','2000-03-10'),
(3, NULL, NULL, NULL,'A9Z','2000-03-05');

insert into t_column_table_0286 select generate_series(1, 100)%98, generate_series(1, 100)%20, generate_series(1, 100)%13, generate_series(1, 100)%6,'A'||(generate_series(11,20))||'Z', date'2000-03-01'+generate_series(11,20);

--step2:子查询外层having引用子链接中的目标列;expect:成功
select 1 from (select transaction_timestamp() as aa from t_column_table_0286 where f1 <=to_date('2010-01-02') and c1 > 12 or statement_timestamp() >=current_timestamp and rownum < 6 group by c1) t1
group by t1.aa having t1.aa <=transaction_timestamp();

--step3:清理环境;expect:成功
drop table t_column_table_0286 cascade;
