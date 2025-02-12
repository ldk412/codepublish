-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例37: 测试函数的修改
-- Step1: 创建函数并测试
create function test_strict(text) returns text as
    'select coalesce($1, ''got passed a null'');'
    language sql returns null on null input;
select test_strict(NULL);
-- 预期结果：成功

-- Step2: 修改函数行为
alter function test_strict(text) called on null input;
select test_strict(NULL);
-- 预期结果：成功

-- Step3: 创建非严格函数并测试
create function non_strict(text) returns text as
    'select coalesce($1, ''got passed a null'');'
    language sql called on null input;
select non_strict(NULL);
-- 预期结果：成功

-- Step4: 修改非严格函数行为
alter function non_strict(text) returns null on null input;
select non_strict(NULL);
-- 预期结果：成功

-- Step5: 清理测试环境
drop function test_strict;
drop function non_strict;
-- 预期结果：成功



