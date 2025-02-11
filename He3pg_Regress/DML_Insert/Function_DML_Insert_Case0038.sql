-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例38：插入数据到多级分区表，成功
INSERT INTO part_ee_ff1 VALUES ('ff', 1);
INSERT INTO part_ee_ff2 VALUES ('ff', 11);
INSERT INTO part_default_p1 VALUES ('cd', 25);
INSERT INTO part_default_p2 VALUES ('de', 35);
INSERT INTO list_parted VALUES ('ab', 21);
INSERT INTO list_parted VALUES ('xx', 1);
INSERT INTO list_parted VALUES ('yy', 2);

