-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例15: 测试`ALTER TABLE SET WITH/WITHOUT OIDS`命令
-- Step1: 创建表并测试`WITH OIDS`选项
CREATE SEQUENCE altstartwith_oid_seq;
CREATE TABLE altstartwith (
                              col integer,
                              oid oid PRIMARY KEY DEFAULT nextval('altstartwith_oid_seq')
);
-- 预期结果：成功

-- Step2: 插入数据
insert into altstartwith values (1);
-- 预期结果：成功

-- Step3: 查询数据
select oid > 0, * from altstartwith;
-- 预期结果：成功

-- Step4: 设置`WITHOUT OIDS`
alter table altstartwith set without oids;
-- 预期结果：成功

-- Step5: 查询数据
select oid > 0, * from altstartwith; -- 预期结果：失败
select * from altstartwith;
-- 预期结果：成功

-- Step6: 清理测试环境
drop table altstartwith;
-- 预期结果：成功



