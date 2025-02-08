-- @testpoint: Regress, Function, Macaddr
-- @owner: chenxumei

-- 测试用例5：验证macaddr类型的比较运算
-- 用例描述：验证macaddr类型的比较运算是否正确。
-- Step1：验证小于比较
SELECT b < '08:00:2b:01:02:04' FROM macaddr_data WHERE a = 1; -- true
-- 预期结果：返回`True`，表示字段b的值小于'08:00:2b:01:02:04'
-- Step2：验证大于比较
SELECT b > '08:00:2b:01:02:04' FROM macaddr_data WHERE a = 1; -- false
-- 预期结果：返回`False`，表示字段b的值不大于'08:00:2b:01:02:04'
-- Step3：验证大于比较
SELECT b > '08:00:2b:01:02:03' FROM macaddr_data WHERE a = 1; -- false
-- 预期结果：返回`False`，表示字段b的值不大于'08:00:2b:01:02:03'
-- Step4：验证小于等于比较
SELECT b <= '08:00:2b:01:02:04' FROM macaddr_data WHERE a = 1; -- true
-- 预期结果：返回`True`，表示字段b的值小于等于'08:00:2b:01:02:04'
-- Step5：验证大于等于比较
SELECT b >= '08:00:2b:01:02:04' FROM macaddr_data WHERE a = 1; -- false
-- 预期结果：返回`False`，表示字段b的值不大于等于'08:00:2b:01:02:04'
-- Step6：验证等于比较
SELECT b = '08:00:2b:01:02:03' FROM macaddr_data WHERE a = 1; -- true
-- 预期结果：返回`True`，表示字段b的值等于'08:00:2b:01:02:03'
-- Step7：验证不等于比较
SELECT b <> '08:00:2b:01:02:04' FROM macaddr_data WHERE a = 1; -- true
-- 预期结果：返回`True`，表示字段b的值不等于'08:00:2b:01:02:04'
-- Step8：验证不等于比较
SELECT b <> '08:00:2b:01:02:03' FROM macaddr_data WHERE a = 1; -- false
-- 预期结果：返回`False`，表示字段b的值等于'08:00:2b:01:02:03'

