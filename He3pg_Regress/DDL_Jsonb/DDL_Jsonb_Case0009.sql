-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例9：验证JSONB与时间戳的转换
-- 用例描述：验证JSONB与时间戳的转换
-- Step1：验证普通时间戳
select to_jsonb(timestamp '2014-05-28 12:22:35.614298');
-- Step2：验证带时区的时间戳
BEGIN;
SET LOCAL TIME ZONE 10.5;
select to_jsonb(timestamptz '2014-05-28 12:22:35.614298-04');
SET LOCAL TIME ZONE -8;
select to_jsonb(timestamptz '2014-05-28 12:22:35.614298-04');
COMMIT;
-- Step3：验证日期
select to_jsonb(date '2014-05-28');
-- Step4：验证无穷大和负无穷大的日期和时间戳
select to_jsonb(date 'Infinity');
select to_jsonb(date '-Infinity');
select to_jsonb(timestamp 'Infinity');
select to_jsonb(timestamp '-Infinity');
select to_jsonb(timestamptz 'Infinity');
select to_jsonb(timestamptz '-Infinity');

