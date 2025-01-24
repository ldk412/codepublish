-- @owner:ruanxiaodong
-- @testpoint:10.异常测试,部分测试点合理报错

-- step1:创建普通序列，步长为1，其他属性为默认值; expect:成功
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_increment_case0010_1;
CREATE SEQUENCE seqopengauss_alter_sequence_increment_case0010_1 INCREMENT BY 1;

-- step2:查看当前序列步长; expect:成功(1 row)
SELECT increment_by 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_increment_case0010_1';

-- step3:激活当前序列; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0010_1');

-- step4:查看步长设置是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0010_1');

-- step5:修改序列步长为异常字段; expect:报错:ERROR:syntax error
ALTER SEQUENCE seqopengauss_alter_sequence_increment_case0010_1 INCREMENT BY aaaa;

-- step6:查看当前序列步长; expect:成功(1 row)
SELECT increment_by 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_increment_case0010_1';

-- step7:验证序列是否正常; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_increment_case0010_1');

-- step8:清理环境; expect:成功
DROP SEQUENCE seqopengauss_alter_sequence_increment_case0010_1;