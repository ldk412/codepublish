-- @testpoint: 查询添加高斯噪声后的最大值，最小值及其ID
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

-- 查询最大值及其对应的id
SELECT id, value
FROM test_data
ORDER BY value DESC
LIMIT 1;

-- 查询最小值及其对应的id
SELECT id, value
FROM test_data
ORDER BY value ASC
LIMIT 1;

CREATE  TABLE gaussian_noisy_data_0 AS
SELECT id, add_gaussian_noise(value, 0) AS noisy_value
FROM test_data;

CREATE  TABLE gaussian_noisy_data_1 AS
SELECT id, add_gaussian_noise(value, 1) AS noisy_value
FROM test_data;

CREATE  TABLE gaussian_noisy_data_2 AS
SELECT id, add_gaussian_noise(value, 2) AS noisy_value
FROM test_data;


-- 查询添加噪声后的最大值及其对应的id
SELECT id, noisy_value
FROM gaussian_noisy_data_0
ORDER BY noisy_value DESC
LIMIT 1;

-- 查询添加噪声后的最小值及其对应的id
SELECT id, noisy_value
FROM gaussian_noisy_data_0
ORDER BY noisy_value ASC
LIMIT 1;

-- 查询添加噪声后的最大值及其对应的id
SELECT id, noisy_value
FROM gaussian_noisy_data_1
ORDER BY noisy_value DESC
LIMIT 1;

-- 查询添加噪声后的最小值及其对应的id
SELECT id, noisy_value
FROM gaussian_noisy_data_1
ORDER BY noisy_value ASC
LIMIT 1;

-- 查询添加噪声后的最大值及其对应的id
SELECT id, noisy_value
FROM gaussian_noisy_data_2
ORDER BY noisy_value DESC
LIMIT 1;

-- 查询添加噪声后的最小值及其对应的id
SELECT id, noisy_value
FROM gaussian_noisy_data_2
ORDER BY noisy_value ASC
LIMIT 1;

DROP EXTENSION diffprivguard;
drop table gaussian_noisy_data_0;
drop table gaussian_noisy_data_1;
drop table gaussian_noisy_data_2;
drop table test_data;