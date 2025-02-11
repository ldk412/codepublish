-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例13: 测试`format_type`函数。预期结果：成功
--Step1: 测试`format_type`函数
select format_type('varchar'::regtype, 42);
select format_type('bpchar'::regtype, null);
select format_type('bpchar'::regtype, -1);



