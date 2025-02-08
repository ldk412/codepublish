-- @testpoint: Regress, Function, SQL_Notnull, 测试支持优化器在有not null属性的列上检测出is null的谓词
-- @owner: zhouwen
-- step1: 创建临时表c,插入1000万行数据
CREATE TABLE c(
                  "c1" integer NOT NULL,
                  "c2" integer
);
--预期结果：创建表成功

-- step2: 在表c中插入1000万行随机数据
INSERT INTO c (c1, c2)
SELECT s, s FROM generate_series(1, 10000000) s;
--预期结果：插入数据成功

-- step3：未设置优化器程序，显示查询的执行计划，并且实际执行该查询，同时提供详细的性能分析信息
explain analyze select * from c where c1 is null;


-- step4：设置优化器程序，显示查询的执行计划，并且实际执行该查询，同时提供详细的性能分析信息，与step3得出的结果性能对比
set enable_null_optimize to 'on';
explain analyze select * from c where c1 is null;
set enable_null_optimize to 'off';

-- step5：清理数据
drop table c;