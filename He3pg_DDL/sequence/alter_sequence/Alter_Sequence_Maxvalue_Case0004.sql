-- @owner:ruanxiaodong
-- @testpoint:4.异常测试:非常规字段测试,部分测试点合理报错

-- step1:创建普通序列，最小值为1,起始值为3，步长为-2，最大值为3，其他属性默认; expect:成功
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_maxvalue_case0004_1;
CREATE SEQUENCE seqopengauss_alter_sequence_maxvalue_case0004_1 MINVALUE 1 INCREMENT BY -2 START WITH 3 MAXVALUE 3;

-- step2:查看当前序列最大值; expect:成功(1 row)
SELECT max_value 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_maxvalue_case0004_1';

-- step3:使用非常规字段修改序列最大值; expect:报错：error
ALTER SEQUENCE seqopengauss_alter_sequence_maxvalue_case0004_1 MAXVALUE aaaa;

-- step4:查看当前序列最大值; expect:成功(1 row)
SELECT max_value 
FROM pg_sequences 
WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_maxvalue_case0004_1';

-- step5:清理环境; expect:成功
DROP SEQUENCE seqopengauss_alter_sequence_maxvalue_case0004_1;