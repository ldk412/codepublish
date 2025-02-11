-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例16：插入数据到复合类型字段的数组元素，成功
INSERT INTO inserttest (f3.if2[1], f3.if2[2]) VALUES ('foo', 'bar');
INSERT INTO inserttest (f3.if2[1], f3.if2[2]) VALUES ('foo', 'bar'), ('baz', 'quux');
INSERT INTO inserttest (f3.if2[1], f3.if2[2]) SELECT 'bear', 'beer';

