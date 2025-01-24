-- @owner:ruanxiaodong
-- @testpoint: 测试序列属性组合修改

-- step1: 创建一个普通序列，属性默认; expect: 成功(1 row)
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_combing_case0004_1;
CREATE SEQUENCE seqopengauss_alter_sequence_combing_case0004_1;

-- step2: 查看序列当前属性; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0004_1';

-- step3: 修改序列步长为5，最大值为10; expect: 成功
ALTER SEQUENCE seqopengauss_alter_sequence_combing_case0004_1 INCREMENT BY 5 MAXVALUE 10;

-- step4: 查看修改是否生效; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0004_1';

-- step5: 修改序列，最小值为-20，序列循环; expect: 成功
ALTER SEQUENCE seqopengauss_alter_sequence_combing_case0004_1 MINVALUE -20 CYCLE;

-- step6: 查看修改是否生效; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0004_1';

-- step7: 修改下一个值为5，缓存值为20; expect: 成功
ALTER SEQUENCE seqopengauss_alter_sequence_combing_case0004_1 RESTART WITH 5 CACHE 20;

-- step8: 查看修改是否生效; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0004_1';

-- step9: 清理环境: expect: 成功(1 row)
DROP SEQUENCE seqopengauss_alter_sequence_combing_case0004_1;