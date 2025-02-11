-- @testpoint: Regress, Function, DDL_Horology
-- @owner: zhangwenlin

-- 测试用例 2：测试时间戳输入格式
-- 用例描述：测试各种时间戳输入格式是否正确。
-- Step1：测试标准时间戳格式
SELECT timestamp with time zone '20011227 040506+08';
SELECT timestamp with time zone '20011227 040506-08';
SELECT timestamp with time zone '20011227 040506.789+08';
SELECT timestamp with time zone '20011227 040506.789-08';
-- Step2：测试 ISO 格式
SELECT timestamp with time zone '20011227T040506+08';
SELECT timestamp with time zone '20011227T040506-08';
SELECT timestamp with time zone '20011227T040506.789+08';
SELECT timestamp with time zone '20011227T040506.789-08';
-- Step3：测试其他格式
SELECT timestamp with time zone '2001-12-27 04:05:06.789-08';
SELECT timestamp with time zone '2001.12.27 04:05:06.789-08';
SELECT timestamp with time zone '2001/12/27 04:05:06.789-08';

-- Step4：测试 DMY 格式（应失败）
-- SELECT timestamp with time zone '27/12/2001 04:05:06.789-08'; -- 预期失败
-- Step5：切换到 DMY 格式后测试
SET datestyle TO DMY;
SELECT timestamp with time zone '27/12/2001 04:05:06.789-08';
-- 预期结果：前几条查询成功，最后一条查询在切换格式后成功

