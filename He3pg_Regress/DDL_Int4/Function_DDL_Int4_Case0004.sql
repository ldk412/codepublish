-- @testpoint: Regress, Function, DDL_Int4
-- @owner: zhangwenlin

-- 测试用例4：数学运算
-- 用例描述：对 INT4_TBL 表中的数据进行数学运算，验证结果是否正确。
-- Step1：查询 f1 为奇数的数据
SELECT '' AS one, i.* FROM INT4_TBL i WHERE (i.f1 % int2 '2') = int2 '1';
-- Step2：查询 f1 为偶数的数据
SELECT '' AS three, i.* FROM INT4_TBL i WHERE (i.f1 % int4 '2') = int2 '0';
-- Step3：查询 f1 乘以 2 的结果
SELECT '' AS five, i.f1, i.f1 * int2 '2' AS x FROM INT4_TBL i WHERE abs(f1) < 1073741824;
SELECT '' AS five, i.f1, i.f1 * int4 '2' AS x FROM INT4_TBL i WHERE abs(f1) < 1073741824;
-- Step4：查询 f1 加 2 的结果
SELECT '' AS five, i.f1, i.f1 + int2 '2' AS x FROM INT4_TBL i WHERE f1 < 2147483646;
SELECT '' AS five, i.f1, i.f1 + int4 '2' AS x FROM INT4_TBL i WHERE f1 < 2147483646;
-- Step5：查询 f1 减 2 的结果
SELECT '' AS five, i.f1, i.f1 - int2 '2' AS x FROM INT4_TBL i WHERE f1 > -2147483647;

SELECT '' AS five, i.f1, i.f1 - int4 '2' AS x FROM INT4_TBL i WHERE f1 > -2147483647;
-- Step6：查询 f1 除以 2 的结果
SELECT '' AS five, i.f1, i.f1 / int2 '2' AS x FROM INT4_TBL i;
SELECT '' AS five, i.f1, i.f1 / int4 '2' AS x FROM INT4_TBL i;
-- 预期结果：运算成功，返回正确的结果

