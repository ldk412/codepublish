-- @testpoint: Regress, Function, DDL_Int4
-- @owner: zhangwenlin

-- 测试用例6：边界值和特殊情况
-- 用例描述：测试 INT4_TBL 表中的边界值和特殊情况，包括 INT_MIN 和 INT_MAX 的运算。
-- Step1：测试 INT_MIN 的左移操作
SELECT (-1::int4<<31)::text;
SELECT ((-1::int4<<31)+1)::text;
-- Step2：测试 INT_MIN 的乘法运算
SELECT (-2147483648)::int4 % (-1)::int4;
SELECT (-2147483648)::int4 % (-1)::int2;
-- 预期结果：运算成功，返回正确的结果


