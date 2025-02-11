-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例92：测试多级元组，成功
ALTER TABLE mlparted ADD COLUMN d int, ADD COLUMN e int;
ALTER TABLE mlparted DROP COLUMN e;
CREATE TABLE mlparted5 PARTITION OF mlparted FOR VALUES FROM (1, 40) TO (1, 50) PARTITION BY RANGE (c);
CREATE TABLE mlparted5_ab PARTITION OF mlparted5 FOR VALUES FROM ('a') TO ('c') PARTITION BY LIST (c);
CREATE TABLE mlparted5_cd PARTITION OF mlparted5 FOR VALUES FROM ('c') TO ('e') PARTITION BY LIST (c);
CREATE TABLE mlparted5_a PARTITION OF mlparted5_ab FOR VALUES IN ('a');
CREATE TABLE mlparted5_b (d int, b int, c text, a int);
ALTER TABLE mlparted5_ab ATTACH PARTITION mlparted5_b FOR VALUES IN ('b');
TRUNCATE mlparted;

