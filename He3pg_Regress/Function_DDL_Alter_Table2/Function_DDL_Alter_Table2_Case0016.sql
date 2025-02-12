-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例16: 测试继承表的`WITH/WITHOUT OIDS`选项
-- Step1: 创建表并测试`WITH OIDS`选项

CREATE TABLE altstartwith (
                              col integer,
                              oid oid PRIMARY KEY DEFAULT nextval('altstartwith_oid_seq'));
-- 预期结果：成功

-- Step2: 创建继承表
create table altinhoid () inherits (altstartwith);
-- 预期结果：成功

-- Step3: 插入数据
insert into altinhoid values (1);
-- 预期结果：成功

-- Step4: 查询数据
select oid > 0, * from altinhoid;
-- 预期结果：成功

-- Step5: 清理测试环境
drop table altstartwith,altinhoid cascade;
-- 预期结果：成功



