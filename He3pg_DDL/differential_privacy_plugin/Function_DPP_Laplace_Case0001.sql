-- @testpoint: 差分隐私保护——添加拉普拉斯噪声
-- @owner: fanfada

-- 创建测试表
drop table if exists test_data;
CREATE TABLE test_data
(
    id    serial PRIMARY KEY,
    value double precision
);

-- 插入10条数据
INSERT INTO test_data (value) VALUES
      (10.5), (20.3), (30.7), (40.2), (50.8),
      (60.1), (70.4), (80.6), (90), (110.9);

DROP EXTENSION if exists diffprivguard;
CREATE EXTENSION diffprivguard;

-- 计算平均值
SELECT AVG(value) AS mean FROM test_data;

-- 计算添加拉普拉斯噪声后的平均值；expect：成功
SELECT avg(add_laplace_noise(value, 0)) FROM test_data;

SELECT avg(add_laplace_noise(value, 1)) FROM test_data;

SELECT avg(add_laplace_noise(value, 2)) FROM test_data;
-- 错误的隐私等级；expect：合理报错
SELECT avg(add_laplace_noise(value, -1)) FROM test_data;

DROP EXTENSION diffprivguard;
drop table test_data;
