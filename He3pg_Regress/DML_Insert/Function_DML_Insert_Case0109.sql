-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例109：插入数据到范围分区表，成功
INSERT INTO mcrparted VALUES (0, 1, 1);
INSERT INTO mcrparted0 VALUES (0, 1, 1);

INSERT INTO mcrparted VALUES (9, 1000, 1);
INSERT INTO mcrparted1 VALUES (9, 1000, 1);
INSERT INTO mcrparted VALUES (10, 5, -1);
INSERT INTO mcrparted1 VALUES (10, 5, -1);
INSERT INTO mcrparted VALUES (2, 1, 0);
INSERT INTO mcrparted1 VALUES (2, 1, 0);

INSERT INTO mcrparted VALUES (10, 6, 1000);
INSERT INTO mcrparted2 VALUES (10, 6, 1000);
INSERT INTO mcrparted VALUES (10, 1000, 1000);
INSERT INTO mcrparted2 VALUES (10, 1000, 1000);

