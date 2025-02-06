-- @testpoint: not null 优化器性能测试
-- @owner: fanfada

--step1:创建表;expect:成功
drop table IF EXISTS c;
CREATE TABLE c
(
    "c1" integer NOT NULL,
    "c2" integer
);

--step2:插入数据;expect:成功
INSERT INTO c (c1, c2)
SELECT s, s FROM generate_series(1, 10000000) s;

--step3:explain查询计划;expect:成功
explain select * from c where c1 is null;

--step4:打开enable_null_optimize优化器，explain查询计划;expect:成功
set enable_null_optimize to 'on';
explain select * from c where c1 is null;
set enable_null_optimize to 'off';

--step3:清理环境;expect:成功
drop table c;