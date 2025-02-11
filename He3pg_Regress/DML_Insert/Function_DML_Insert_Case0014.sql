-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例14：插入数据到复合类型字段，成功
INSERT INTO inserttest (f3.if1, f3.if2) VALUES (1, array['foo']);
INSERT INTO inserttest (f3.if1, f3.if2) VALUES (1, '{foo}'), (2, '{bar}');
INSERT INTO inserttest (f3.if1, f3.if2) SELECT 3, '{baz,quux}';

