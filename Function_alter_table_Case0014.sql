-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 添加外键约束
DROP TABLE IF EXISTS attmp2,attmp3 cascade;
CREATE TABLE attmp2 (a int primary key);
CREATE TABLE attmp3 (a int, b int);
INSERT INTO attmp2 VALUES (1), (2), (3), (4);
INSERT INTO attmp3 VALUES (1, 10), (1, 20), (5, 50);
-- 添加外键约束，预期失败，列名不存在
-- ALTER TABLE attmp3 ADD CONSTRAINT attmpconstr FOREIGN KEY (c) REFERENCES attmp2 MATCH FULL;
-- 添加外键约束，预期失败，目标列不存在
-- ALTER TABLE attmp3 ADD CONSTRAINT attmpconstr FOREIGN KEY (a) REFERENCES attmp2 (b) MATCH FULL;
-- 添加外键约束，预期失败，数据不匹配
-- ALTER TABLE attmp3 ADD CONSTRAINT attmpconstr FOREIGN KEY (a) REFERENCES attmp2 MATCH FULL;
DELETE FROM attmp3 WHERE a = 5;
ALTER TABLE attmp3 ADD CONSTRAINT attmpconstr FOREIGN KEY (a) REFERENCES attmp2 MATCH FULL;