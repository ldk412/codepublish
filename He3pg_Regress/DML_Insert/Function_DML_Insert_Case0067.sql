-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例67：验证多级分区表的属性编号，成功
SELECT attrelid::regclass, attname, attnum
FROM pg_attribute
WHERE attname = 'a'
  AND (attrelid = 'mlparted'::regclass
    OR attrelid = 'mlparted1'::regclass
    OR attrelid = 'mlparted11'::regclass)
ORDER BY attrelid::regclass::text;
-- 预期结果：
--  attrelid  | attname | attnum 
-- -----------+---------+--------
-- mlparted   | a       |      1
-- mlparted1  | a       |      2
-- mlparted11 | a       |      4
-- (3 rows)

