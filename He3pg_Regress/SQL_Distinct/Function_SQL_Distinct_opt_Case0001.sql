-- @testpoint: Regress, Function, SQL_Distinct, 测试支持优化器利用主键优化distinct执行计划
-- @owner: zhouwen
-- step1: 创建临时表students_ten,插入10万行数据
CREATE TABLE students_ten (
                              student_id SERIAL PRIMARY KEY,
                              name VARCHAR(50),
                              age INT
);

-- step2: 在临时表students_ten,插入10万行随机数据
DO $$
    DECLARE
        i INT := 0;
    BEGIN
        FOR i IN 1..100000 LOOP
                INSERT INTO students_ten (name, age)
                VALUES (
                           'Student' || i,
                           (random() * (30 - 20 + 1) + 20)::INT
                       );
            END LOOP;
    END $$;

-- step3：未设置优化器程序，显示查询的执行计划，并且实际执行该查询，同时提供详细的性能分析信息
set enable_distinctpk_opt='off';
show enable_distinctpk_opt;
EXPLAIN ANALYZE SELECT DISTINCT student_id,name FROM students_ten;

-- step4：设置优化器程序，显示查询的执行计划，并且实际执行该查询，同时提供详细的性能分析信息，与step3得出的结果性能对比
set enable_distinctpk_opt='on';
show enable_distinctpk_opt;
EXPLAIN ANALYZE SELECT DISTINCT student_id,name FROM students_ten;

--step5：清理数据
DROP TABLE students_ten;

