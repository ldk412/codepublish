-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例85: 测试分区表的元组转换
-- Step1: 创建分区表
CREATE TABLE bar1 (a integer, b integer NOT NULL DEFAULT 1)
PARTITION BY RANGE (a);
CREATE TABLE bar2 (a integer);
INSERT INTO bar2 VALUES (1);
-- 预期结果：成功

-- Step2: 添加列并附加分区
ALTER TABLE bar2 ADD COLUMN b integer NOT NULL DEFAULT 1;
ALTER TABLE bar1 ATTACH PARTITION bar2 DEFAULT;
-- 预期结果：成功

-- Step3: 测试查询
SELECT * FROM bar1;
-- 预期结果：成功

-- Step4: 测试触发器函数
CREATE FUNCTION xtrig() RETURNS TRIGGER LANGUAGE plpgsql
AS $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN SELECT * FROM old LOOP
        RAISE INFO 'a=%, b=%', r.a, r.b;
    END LOOP;
    RETURN NULL;
END;
$$;
/
CREATE TRIGGER xtrig
AFTER UPDATE ON bar1
REFERENCING OLD TABLE AS old
FOR EACH STATEMENT EXECUTE PROCEDURE xtrig();
-- 预期结果：成功

-- Step5: 清理测试环境
UPDATE bar1 SET a = a + 1 WHERE a=1;
DROP TABLE bar1, bar2;
DROP FUNCTION xtrig();
-- 预期结果：成功



