-- @testpoint: Regress, Function, DDL_numeric
-- @owner:jiamin
-- 创建表，成功
DROP TABLE IF EXISTS num_data;
CREATE TABLE num_data (id int4, val numeric(210,10));
-- 创建预期结果表（加法），成功
CREATE TABLE num_exp_add (id1 int4, id2 int4, expected numeric(210,10));
-- 创建预期结果表（减法），成功
CREATE TABLE num_exp_sub (id1 int4, id2 int4, expected numeric(210,10));
-- 创建预期结果表（除法），成功
CREATE TABLE num_exp_div (id1 int4, id2 int4, expected numeric(210,10));
-- 创建预期结果表（乘法），成功
CREATE TABLE num_exp_mul (id1 int4, id2 int4, expected numeric(210,10));
-- 创建预期结果表（平方根），成功
CREATE TABLE num_exp_sqrt (id int4, expected numeric(210,10));
-- 创建预期结果表（自然对数），成功
CREATE TABLE num_exp_ln (id int4, expected numeric(210,10));
-- 创建预期结果表（以10为底对数），成功
CREATE TABLE num_exp_log10 (id int4, expected numeric(210,10));
-- 创建预期结果表（10的自然对数次幂），成功
CREATE TABLE num_exp_power_10_ln (id int4, expected numeric(210,10));
-- 创建预期结果表（结果），成功
CREATE TABLE num_result (id1 int4, id2 int4, result numeric(210,10));
-- 创建索引，成功
CREATE UNIQUE INDEX num_exp_add_idx ON num_exp_add (id1, id2);
CREATE UNIQUE INDEX num_exp_sub_idx ON num_exp_sub (id1, id2);
CREATE UNIQUE INDEX num_exp_div_idx ON num_exp_div (id1, id2);
CREATE UNIQUE INDEX num_exp_mul_idx ON num_exp_mul (id1, id2);
CREATE UNIQUE INDEX num_exp_sqrt_idx ON num_exp_sqrt (id);
CREATE UNIQUE INDEX num_exp_ln_idx ON num_exp_ln (id);
CREATE UNIQUE INDEX num_exp_log10_idx ON num_exp_log10 (id);
CREATE UNIQUE INDEX num_exp_power_10_ln_idx ON num_exp_power_10_ln (id);
-- 清理环境；成功
DROP TABLE num_data;
DROP TABLE num_exp_add;
DROP TABLE num_exp_sub;
DROP TABLE num_exp_div;
DROP TABLE num_exp_mul;
DROP TABLE num_exp_sqrt;
DROP TABLE num_exp_ln;
DROP TABLE num_exp_log10;
DROP TABLE num_exp_power_10_ln;
DROP TABLE num_result;