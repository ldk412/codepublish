-- @owner:ruanxiaodong
-- @testpoint:5.测试修改大序列缓存值

-- step1:创建一个普通序列，cache值为1，其他属性默认;expect:成功(1 row)
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_cache_case0005_1;
CREATE SEQUENCE seqopengauss_alter_sequence_cache_case0005_1 CACHE 1;


-- step2:修改序列cache值为1000;expect:成功
ALTER SEQUENCE seqopengauss_alter_sequence_cache_case0005_1 CACHE 1000;


-- step3:修改序列cache值为3;expect:成功
ALTER SEQUENCE seqopengauss_alter_sequence_cache_case0005_1 CACHE 3;


-- step4:清理环境:expect:成功(1 row)
DROP SEQUENCE seqopengauss_alter_sequence_cache_case0005_1;