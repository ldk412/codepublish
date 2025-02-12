-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例83: 测试在表使用中附加分区的限制
-- Step1: 创建分区表
CREATE TABLE tab_part_attach (a int) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 创建触发器函数
CREATE OR REPLACE FUNCTION func_part_attach() RETURNS TRIGGER
LANGUAGE plpgsql AS $$
BEGIN
    EXECUTE 'CREATE TABLE tab_part_attach_1 (a int)';
    EXECUTE 'ALTER TABLE tab_part_attach ATTACH PARTITION tab_part_attach_1 FOR VALUES IN (1)';
    RETURN NULL;
END $$;
/
-- 预期结果：成功

-- Step3: 创建触发器
CREATE TRIGGER trig_part_attach BEFORE INSERT ON tab_part_attach
FOR EACH STATEMENT EXECUTE PROCEDURE func_part_attach();
/
-- 预期结果：成功

-- Step4: 测试插入数据（应失败，因为触发器尝试附加分区）
INSERT INTO tab_part_attach VALUES (1);
-- 预期结果：失败

-- Step5: 清理测试环境
DROP TABLE tab_part_attach;
DROP FUNCTION func_part_attach();
-- 预期结果：成功



