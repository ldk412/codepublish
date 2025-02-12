-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例66：测试多级分区表的属性编号，成功
DROP TABLE IF EXISTS mlparted;
CREATE TABLE mlparted (a int, b int) PARTITION BY RANGE (a, b);
CREATE TABLE mlparted1 (b int NOT NULL, a int NOT NULL) PARTITION BY RANGE ((b+0));
CREATE TABLE mlparted11 (LIKE mlparted1);
ALTER TABLE mlparted11 DROP a;
ALTER TABLE mlparted11 ADD a int;
ALTER TABLE mlparted11 DROP a;
ALTER TABLE mlparted11 ADD a int NOT NULL;

