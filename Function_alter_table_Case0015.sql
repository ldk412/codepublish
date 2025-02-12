-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 验证外键约束
ALTER TABLE attmp3 DROP CONSTRAINT attmpconstr;
INSERT INTO attmp3 VALUES (5, 50);
ALTER TABLE attmp3 ADD CONSTRAINT attmpconstr FOREIGN KEY (a) REFERENCES attmp2 MATCH FULL NOT VALID;
-- 验证约束，预期失败，数据不匹配
-- ALTER TABLE attmp3 VALIDATE CONSTRAINT attmpconstr;
DELETE FROM attmp3 WHERE a = 5;
ALTER TABLE attmp3 VALIDATE CONSTRAINT attmpconstr;