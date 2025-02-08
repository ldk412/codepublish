-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例4：验证line类型与point类型的距离计算
-- 用例描述：验证line类型与point类型的距离计算是否正确，计算字段s与点'(0.1,0.1)'的距离，并筛选距离小于1的记录。
SELECT * FROM LINE_TBL WHERE (point '(0.1,0.1)' <-> s) < 1;
-- 预期结果：返回表中所有满足条件的记录，即字段s与点'(0.1,0.1)'的距离小于1

