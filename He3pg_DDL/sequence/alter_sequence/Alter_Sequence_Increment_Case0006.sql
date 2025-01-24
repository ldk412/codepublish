-- @owner:ruanxiaodong
-- @testpoint:6.测试序列步长由大到小修改

-- step1:创建普通序列，步长为10，其他属性为默认值; expect:成功
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_increment_case0006_1;
CREATE SEQUENCE seqopengauss_alter_sequence_increment_case0006_1 INCREMENT BY 10;

-- step2:查看当前序列步长; expect:成功(1 row)
SELECT increment_by 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_increment_case0006_1';

-- step3:激活当前序列; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0006_1');

-- step4:查看步长设置是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0006_1');

-- step5:将序列步长修改为2; expect:成功
ALTER SEQUENCE seqopengauss_alter_sequence_increment_case0006_1 INCREMENT BY 2;

-- step6:查看当前序列步长; expect:成功(1 row)
SELECT increment_by 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_increment_case0006_1';

-- step7:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0006_1');

-- step8:将序列步长修改为-5; expect:成功
ALTER SEQUENCE seqopengauss_alter_sequence_increment_case0006_1 INCREMENT BY -5;

-- step9:查看当前序列步长; expect:成功(1 row)
SELECT increment_by 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_increment_case0006_1';

-- step10:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0006_1');

-- step11:清理环境; expect:成功
DROP SEQUENCE seqopengauss_alter_sequence_increment_case0006_1;