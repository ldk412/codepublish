-- @owner:ruanxiaodong
-- @testpoint:6.异常测试:修改最大值小于最小值，部分测试点合理报错

-- step1:创建普通序列，最小值为-1,起始值为1，步长为2，最大值为3，其他属性默认; expect:成功
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_maxvalue_case0006_1;
CREATE SEQUENCE seqopengauss_alter_sequence_maxvalue_case0006_1 MINVALUE -1 INCREMENT BY 2 START WITH 1 MAXVALUE 3;

-- step2:查看当前序列最大值; expect:成功(1 row)
SELECT max_value 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_maxvalue_case0006_1';

-- step3:修改序列最大值为-3; expect:报错:error
ALTER SEQUENCE seqopengauss_alter_sequence_maxvalue_case0006_1 MAXVALUE -3;

-- step4:查看当前序列最大值; expect:成功(1 row)
SELECT max_value 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_maxvalue_case0006_1';

-- step5:清理环境; expect:成功
DROP SEQUENCE seqopengauss_alter_sequence_maxvalue_case0006_1;