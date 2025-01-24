-- @owner:ruanxiaodong
-- @testpoint: 测试序列属性组合修改

-- step1: 创建一个普通序列，属性默认; expect: 成功(1 row)
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_combing_case0006_1;
CREATE SEQUENCE seqopengauss_alter_sequence_combing_case0006_1;

-- step2: 查看序列当前属性; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0006_1';

-- step3: 修改序列步长为100，最大值为1000，最小值为-258，缓存值为50，起始值为20，循环，下一个值为30; expect: 成功
ALTER SEQUENCE seqopengauss_alter_sequence_combing_case0006_1 
INCREMENT BY 100 
MAXVALUE 1000 
MINVALUE -258 
CACHE 50 
RESTART WITH 20 
CYCLE;

-- 设置下一个值为30
SELECT setval('seqopengauss_alter_sequence_combing_case0006_1', 30);

-- step4: 查看修改是否生效; expect: 成功(1 row)
SELECT * 
FROM pg_sequences 
WHERE schemaname = 'public' 
      AND sequencename = 'seqopengauss_alter_sequence_combing_case0006_1';

-- step5: 清理环境: expect: 成功(1 row)
DROP SEQUENCE seqopengauss_alter_sequence_combing_case0006_1;