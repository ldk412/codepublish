-- @owner:ruanxiaodong
-- @testpoint:1.测试修改序列缓存值

--step1:创建一个普通序列，cache值为1，其他属性默认;expect:成功(1 row)
drop sequence if exists seqopengauss_alter_sequence_cache_case0001_1;
create sequence seqopengauss_alter_sequence_cache_case0001_1 cache 1;

--step2:查看设置是否生效;expect:成功(1 row)

select nextval('seqopengauss_alter_sequence_cache_case0001_1');
select currval('seqopengauss_alter_sequence_cache_case0001_1');

SELECT * FROM pg_sequences WHERE sequencename = 'seqopengauss_alter_sequence_cache_case0001_1';

--step3:修改序列cahce值为5;expect:成功
alter sequence seqopengauss_alter_sequence_cache_case0001_1 cache 5;

--step4:查看修改是否生效;expect:成功(1 row)
select currval('seqopengauss_alter_sequence_cache_case0001_1');

--step5:修改序列cahce值为3;expect:成功
alter sequence seqopengauss_alter_sequence_cache_case0001_1 cache 3;

--step6:查看修改是否生效;expect:成功(1 row)
select currval('seqopengauss_alter_sequence_cache_case0001_1');

--step7:清理环境:expect:成功(1 row)
drop sequence seqopengauss_alter_sequence_cache_case0001_1;