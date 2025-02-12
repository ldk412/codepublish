-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 继承表中的检查约束,成功

DROP TABLE IF EXISTS attmp6,attmp7;
CREATE TABLE attmp6 () INHERITS (attmp3);
CREATE TABLE attmp7 () INHERITS (attmp3);
INSERT INTO attmp6 VALUES (6, 30), (7, 16);
ALTER TABLE attmp3 ADD CONSTRAINT b_le_20 CHECK (b <= 20) NOT VALID;
-- 验证约束，预期失败，数据不匹配
-- ALTER TABLE attmp3 VALIDATE CONSTRAINT b_le_20;
DELETE FROM attmp6 WHERE b > 20;
ALTER TABLE attmp3 VALIDATE CONSTRAINT b_le_20;