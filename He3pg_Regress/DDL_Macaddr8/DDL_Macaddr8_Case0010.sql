-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例10：验证macaddr8类型的比较运算（针对特定记录）
-- 用例描述：验证macaddr8类型的比较运算是否正确，特别是对于特定记录（a = 15）的字段b，包括小于、大于、等于、不等于等条件。
-- Step1：验证小于比较
SELECT b < '08:00:2b:01:02:03:04:06' FROM macaddr8_data WHERE a = 15; -- true
-- 预期结果：返回`True`，表示字段b的值小于'08:00:2b:01:02:03:04:06'
-- Step2：验证大于比较
SELECT b > '08:00:2b:01:02:03:04:06' FROM macaddr8_data WHERE a = 15; -- false
-- 预期结果：返回`False`，表示字段b的值不大于'08:00:2b:01:02:03:04:06'
-- Step3：验证大于比较
SELECT b > '08:00:2b:01:02:03:04:05' FROM macaddr8_data WHERE a = 15; -- false
-- 预期结果：返回`False`，表示字段b的值不大于'08:00:2b:01:02:03:04:05'
-- Step4：验证小于等于比较
SELECT b <= '08:00:2b:01:02:03:04:06' FROM macaddr8_data WHERE a = 15; -- true
-- 预期结果：返回`True`，表示字段b的值小于等于'08:00:2b:01:02:03:04:06'
-- Step5：验证大于等于比较
SELECT b >= '08:00:2b:01:02:03:04:06' FROM macaddr8_data WHERE a = 15; -- false
-- 预期结果：返回`False`，表示字段b的值不大于等于'08:00:2b:01:02:03:04:06'
-- Step6：验证等于比较
SELECT b = '08:00:2b:01:02:03:04:05' FROM macaddr8_data WHERE a = 15; -- true
-- 预期结果：返回`True`，表示字段b的值等于'08:00:2b:01:02:03:04:05'
-- Step7：验证不等于比较
SELECT b <> '08:00:2b:01:02:03:04:06' FROM macaddr8_data WHERE a = 15; -- true
-- 预期结果：返回`True`，表示字段b的值不等于'08:00:2b:01:02:03:04:06'
-- Step8：验证不等于比较
SELECT b <> '08:00:2b:01:02:03:04:05' FROM macaddr8_data WHERE a = 15; -- false
-- 预期结果：返回`False`，表示字段b的值等于'08:00:2b:01:02:03:04:05'

