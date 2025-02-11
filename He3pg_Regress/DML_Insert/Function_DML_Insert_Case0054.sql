-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例54：插入数据到多级分区表，成功
INSERT INTO list_parted VALUES ('aa'), ('cc');
INSERT INTO list_parted SELECT 'Ff', s.a FROM generate_series(1, 29) s(a);
INSERT INTO list_parted SELECT 'gg', s.a FROM generate_series(1, 9) s(a);
INSERT INTO list_parted (b) VALUES (1);

