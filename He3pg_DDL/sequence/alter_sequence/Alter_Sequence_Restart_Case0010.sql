-- @owner:ruanxiaodong

-- @testpoint:10.异常测试：测试修改序列下一个值为非常规字段,部分测试点正常报错

--step1:创建一个普通序列，起始值为1，无最小值，最大值为，步长为-2，其他属性默认;expect:成功(1 row)
drop  sequence if exists seqopengauss_alter_sequence_restart_case00010_1;
create  sequence seqopengauss_alter_sequence_restart_case00010_1 minvalue -5 increment -2 start 1 maxvalue 5;

--step2:查看设置是否生效;expect:成功(1 row)
select last_value from seqopengauss_alter_sequence_restart_case00010_1;

--step3:修改序列下一个值为6;报错:ERROR:syntax error
alter  sequence seqopengauss_alter_sequence_restart_case00010_1 restart test;

--step4:查看修改是否生效;expect:成功(1 row)
select last_value from seqopengauss_alter_sequence_restart_case00010_1;

--step5:验证下一个值是否正确
select nextval('seqopengauss_alter_sequence_restart_case00010_1');

--step6:清理环境:expect:成功(1 row)
drop  sequence seqopengauss_alter_sequence_restart_case00010_1;