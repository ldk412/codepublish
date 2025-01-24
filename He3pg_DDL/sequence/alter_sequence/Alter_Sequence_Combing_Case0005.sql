-- @owner:ruanxiaodong
-- @testpoint: 测试序列属性组合修改

-- step1: 创建一个普通序列，属性默认; expect: 成功(1 row)
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_combing_case0005_1;
CREATE SEQUENCE seqopengauss_alter_sequence_combing_case0005_1;

-- step2: 查看序列当前属性; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0005_1';

-- step3: 修改序列步长为100，最大值为1000，缓存值为50; expect: 成功
ALTER SEQUENCE seqopengauss_alter_sequence_combing_case0005_1 INCREMENT BY 100 MAXVALUE 1000 CACHE 50;

-- step4: 查看修改是否生效; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0005_1';

-- step5: 修改序列，最小值为-200，序列循环,起始值为3; expect: 成功
ALTER SEQUENCE seqopengauss_alter_sequence_combing_case0005_1 MINVALUE -200 CYCLE RESTART WITH 3;

-- step6: 查看修改是否生效; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0005_1';

-- step7: 清理环境: expect: 成功(1 row)
DROP SEQUENCE seqopengauss_alter_sequence_combing_case0005_1;