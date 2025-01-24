-- @owner:ruanxiaodong
-- @testpoint:5.异常测试:修改最大值小于当前值，部分测试点合理报错

-- step1:创建普通序列，最小值为-1,起始值为1，步长为2，最大值为3，其他属性默认; expect:成功
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_maxvalue_case0005_1;
CREATE SEQUENCE seqopengauss_alter_sequence_maxvalue_case0005_1 MINVALUE -1 INCREMENT BY 2 START WITH 1 MAXVALUE 3;

-- step2:查看当前序列最大值; expect:成功(1 row)
SELECT max_value 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_maxvalue_case0005_1';

-- step3:修改最大值为-1; expect:报错:error
ALTER SEQUENCE seqopengauss_alter_sequence_maxvalue_case0005_1 MAXVALUE -1;

-- step4:激活当前序列; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_maxvalue_case0005_1');

-- step5:修改最大值为0; expect:报错:error
ALTER SEQUENCE seqopengauss_alter_sequence_maxvalue_case0005_1 MAXVALUE 0;

-- step6:查看当前序列最大值; expect:成功(1 row)
SELECT max_value 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_maxvalue_case0005_1';

-- step7:清理环境
DROP SEQUENCE seqopengauss_alter_sequence_maxvalue_case0005_1;