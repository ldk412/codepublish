-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例79：准备测试数据，成功
ALTER TABLE mlparted ADD COLUMN c text;
CREATE TABLE mlparted5 (c text, a int NOT NULL, b int NOT NULL) PARTITION BY LIST (c);
CREATE TABLE mlparted5a (a int NOT NULL, c text, b int NOT NULL);
ALTER TABLE mlparted5 ATTACH PARTITION mlparted5a FOR VALUES IN ('a');
ALTER TABLE mlparted ATTACH PARTITION mlparted5 FOR VALUES FROM (1, 40) TO (1, 50);

