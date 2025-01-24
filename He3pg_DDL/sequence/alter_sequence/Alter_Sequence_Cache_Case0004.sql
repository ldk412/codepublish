-- @owner:ruanxiaodong
-- @testpoint:4.异常测试：修改cache不为1后，修改序列属性

-- step1:创建一个普通序列，cache值为10，其他属性默认;expect:成功(1 row)
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_cache_case0004_1;
CREATE SEQUENCE seqopengauss_alter_sequence_cache_case0004_1 CACHE 10;

-- step2:激活序列;expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cache_case0004_1');

-- step3:修改序列步长值为5;expect:成功
ALTER SEQUENCE seqopengauss_alter_sequence_cache_case0004_1 INCREMENT BY 5;

-- step4:查看修改是否生效;expect:成功(1 row)
SELECT increment_by FROM pg_sequences WHERE schemaname = 'public' AND sequencename = 'seqopengauss_alter_sequence_cache_case0004_1';

-- step5:查看序列是否正常;expect:成功，但是值出现空洞
SELECT nextval('seqopengauss_alter_sequence_cache_case0004_1');

-- step6:清理环境:expect:成功(1 row)
DROP SEQUENCE seqopengauss_alter_sequence_cache_case0004_1;