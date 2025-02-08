-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 计算表 aggtest 中列 b 的总体标准差，成功
SELECT stddev_pop(b) FROM aggtest;

-- 计算表 aggtest 中列 b 的样本标准差，成功
SELECT stddev_samp(b) FROM aggtest;

-- 计算表 aggtest 中列 b 的总体方差，成功
SELECT var_pop(b) FROM aggtest;

-- 计算表 aggtest 中列 b 的样本方差，成功
SELECT var_samp(b) FROM aggtest;

-- 计算表 aggtest 中列 b 的总体标准差（转换为 numeric 类型），成功
SELECT stddev_pop(b::numeric) FROM aggtest;

-- 计算表 aggtest 中列 b 的样本标准差（转换为 numeric 类型），成功
SELECT stddev_samp(b::numeric) FROM aggtest;

-- 计算表 aggtest 中列 b 的总体方差（转换为 numeric 类型），成功
SELECT var_pop(b::numeric) FROM aggtest;

-- 计算表 aggtest 中列 b 的样本方差（转换为 numeric 类型），成功
SELECT var_samp(b::numeric) FROM aggtest;