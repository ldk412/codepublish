-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例65：验证自定义类型和域的创建
-- 用例描述：验证自定义类型和域是否正确创建，并确保它们的约束条件生效
-- Step1：创建自定义类型 jbpop
CREATE TYPE jbpop AS (a text, b int, c timestamp);
-- 预期结果：成功创建自定义类型 jbpop，包含字段 a (text), b (int), c (timestamp)
-- Step2：创建非空整数域 jsb_int_not_null
CREATE DOMAIN jsb_int_not_null AS int NOT NULL;
-- 预期结果：成功创建非空整数域 jsb_int_not_null
-- Step3：创建一维整数数组域 jsb_int_array_1d，长度为3
CREATE DOMAIN jsb_int_array_1d AS int[] CHECK(array_length(VALUE, 1) = 3);
-- 预期结果：成功创建一维整数数组域 jsb_int_array_1d，长度必须为3
-- Step4：创建二维整数数组域 jsb_int_array_2d，长度为3
CREATE DOMAIN jsb_int_array_2d AS int[][] CHECK(array_length(VALUE, 2) = 3);
-- 预期结果：成功创建二维整数数组域 jsb_int_array_2d，长度必须为3
-- Step5：创建无序对类型 jb_unordered_pair
CREATE TYPE jb_unordered_pair AS (x int, y int);
-- 预期结果：成功创建无序对类型 jb_unordered_pair，包含字段 x (int), y (int)
-- Step6：创建有序对域 jb_ordered_pair，约束 x <= y
CREATE DOMAIN jb_ordered_pair AS jb_unordered_pair CHECK((value).x <= (value).y);
-- 预期结果：成功创建有序对域 jb_ordered_pair，约束条件 x <= y 生效
-- Step7：创建复杂记录类型 jsbrec
CREATE TYPE jsbrec AS (
    i int,
    ia _int4,
    ia1 int[],
    ia2 int[][],
    ia3 int[][][],
    ia1d jsb_int_array_1d,
    ia2d jsb_int_array_2d,
    t text,
    ta text[],
    c char(10),
    ca char(10)[],
    ts timestamp,
    js json,
    jsb jsonb,
    jsa json[],
    rec jbpop,
    reca jbpop[]
);
-- 预期结果：成功创建复杂记录类型 jsbrec，包含多种字段类型
-- Step8：创建非空整数字段的记录类型 jsbrec_i_not_null
CREATE TYPE jsbrec_i_not_null AS (
    i jsb_int_not_null
);
-- 预期结果：成功创建记录类型 jsbrec_i_not_null，字段 i 为非空整数

