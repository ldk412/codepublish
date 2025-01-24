-- @owner:ruanxiaodong
-- @testpoint:4.测试在事务中修改序列步长

-- step1:创建普通序列，步长为1，其他属性为默认值; expect:成功
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_increment_case0004_1;
CREATE SEQUENCE seqopengauss_alter_sequence_increment_case0004_1 INCREMENT BY 1;

-- step2:查看当前序列步长; expect:成功(1 row)
SELECT increment_by 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_increment_case0004_1';

-- step3:激活当前序列; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0004_1');

-- step4:查看步长设置是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0004_1');

-- step5:在事务中修改序列; expect:成功
BEGIN;
ALTER SEQUENCE seqopengauss_alter_sequence_increment_case0004_1 INCREMENT BY 100;
END;
-- /

-- step6:查看当前序列步长; expect:成功(1 row)
SELECT increment_by 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_increment_case0004_1';

-- step7:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0004_1');

-- step8:在事务中修改序列; expect:成功(1 row)
BEGIN;
ALTER SEQUENCE seqopengauss_alter_sequence_increment_case0004_1 INCREMENT BY 10;
-- step9:提交事务，验证步长是否修改
END;
-- /

-- step10:查看当前序列步长; expect:成功(1 row)
SELECT increment_by 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_increment_case0004_1';

-- step11:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0004_1');

-- step12:清理环境; expect:成功
DROP SEQUENCE seqopengauss_alter_sequence_increment_case0004_1;