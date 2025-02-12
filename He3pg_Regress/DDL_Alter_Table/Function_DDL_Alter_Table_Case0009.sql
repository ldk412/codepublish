-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例9: 测试分区表重命名。预期结果：成功
--Step1: 创建分区表
CREATE TABLE part_attmp (a int primary key) partition by range (a);
CREATE TABLE part_attmp1 PARTITION OF part_attmp FOR VALUES FROM (0) TO (100);

--Step2: 重命名分区表
ALTER TABLE part_attmp RENAME TO part_at2tmp;
ALTER TABLE part_attmp1 RENAME TO part_at2tmp1;

--Step3: 验证重命名
SELECT * FROM part_at2tmp;
SELECT * FROM part_at2tmp1;

--Step4: 删除分区表
DROP TABLE part_at2tmp;


