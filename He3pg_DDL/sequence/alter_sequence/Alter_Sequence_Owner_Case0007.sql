-- @owner:ruanxiaodong

-- @testpoint:7.异常测试：测试修改序列属主为不存在用户，部分测试点合理报错

--step1:创建一个普通序列，属性默认;expect:成功(1 row)
drop  sequence if exists seqopengauss_alter_sequence_owner_case0007_1;
create  sequence seqopengauss_alter_sequence_owner_case0007_1;

--step2:查看序列当前属主;expect:成功(1 row)
select usename from pg_user where usesysid=(select relowner from pg_class where relname='seqopengauss_alter_sequence_owner_case0007_1');

--step3:修改序列属主为u_opengauss_alter_sequence_owner_case0007;expect:报错：ERROR
alter  sequence seqopengauss_alter_sequence_owner_case0007_1 owner to u_opengauss_alter_sequence_owner_case0007;

--step4:查看修改是否生效;expect:成功(1 row)
select usename from pg_user where usesysid=(select relowner from pg_class where relname='seqopengauss_alter_sequence_owner_case0007_1');

--step5:清理环境:expect:成功(1 row)
drop  sequence seqopengauss_alter_sequence_owner_case0007_1;