-- @testpoint: Regress, Function, alter_table
-- @owner: ruanxiaodong
-- 添加和验证检查约束
ALTER TABLE attmp3 ADD CONSTRAINT b_greater_than_ten CHECK (b > 10); -- 预期失败，数据不匹配
ALTER TABLE attmp3 ADD CONSTRAINT b_greater_than_ten CHECK (b > 10) NOT VALID;
-- 验证约束，预期失败，数据不匹配
-- ALTER TABLE attmp3 VALIDATE CONSTRAINT b_greater_than_ten;
DELETE FROM attmp3 WHERE NOT b > 10;
ALTER TABLE attmp3 VALIDATE CONSTRAINT b_greater_than_ten;