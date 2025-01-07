
-- @testpoint:测试修改序列权限控制是否生效，部分测试点合理报错

@connect admin/szoscar55!;

--step1:创建一个普通序列，属性默认;expect:成功
drop large sequence if exists public.seqopengauss_alter_sequence_permission_case0002_1;

create large sequence public.seqopengauss_alter_sequence_permission_case0002_1;

--step2:创建两个用户，属性默认;expect:成功
drop user if existS test1 cascade;

create user test1 with password 'szoscar55!';

drop user if exists test2 cascade;

create user test2 with password 'szoscar55!';

--step3:将角色test2授权给tes1，属性默认;expect:成功
grant test2 to test1;

--step4:查看序列当前属性;expect:成功(1 row)
select * from public.seqopengauss_alter_sequence_permission_case0002_1;

--step5:查看序列属主;expect:成功(1 row)
select usename from pg_user where usesysid=(select relowner from pg_class where relname='seqopengauss_alter_sequence_permission_case0002_1');

@connect test1/szoscar55!;

--step6:修改序列最大值为1000;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 maxvalue 1000;

--step7:修改序列最小值为-258;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 minvalue -258;

--step8:修改序列步长为100;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 increment 100;

--step9:修改序列缓存值为50;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 cache 50;

--step10:修改序列起始值为20;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 start 20;

--step11:修改序列为循环序列;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 cycle;

--step12:修改序列下一个值为30;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 restart 30;

--step13:修改序列属主为omm;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 owner to omm;

@connect admin/szoscar55!;

--step14:验证修改是否生效;expect:成功(1 row)
select * from seqopengauss_alter_sequence_permission_case0002_1;

--step15:验证修改是否生效;expect:成功(1 row)
select usename from pg_user where usesysid=(select relowner from pg_class where relname='seqopengauss_alter_sequence_permission_case0002_1');

--step16:赋予test用户修改序列权限;expect:成功
grant alter on public.seqopengauss_alter_sequence_permission_case0002_1 to test1; 

@connect test1/szoscar55!;

--step17:修改序列最大值为1000;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 maxvalue 1000;

--step18:修改序列最小值为-258;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 minvalue -258;

--step19:修改序列步长为100;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 increment 100;

--step20:修改序列缓存值为50;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 cache 50;

--step21:修改序列起始值为20;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 start 20;

--step22:修改序列为循环序列;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 cycle;

--step23:修改序列下一个值为30;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 restart 30;

--step24:修改序列属主为omm;expect:报错:ERROR
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 owner to omm;

@connect admin/szoscar55!;

--step25:验证修改是否生效;expect:成功(1 row)
select * from seqopengauss_alter_sequence_permission_case0002_1;

--step26:验证修改是否生效;expect:成功(1 row)
select usename from pg_user where usesysid=(select relowner from pg_class where relname='seqopengauss_alter_sequence_permission_case0002_1');

--step27:修改序列属主为test1,并赋予权限;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 owner to test1;

grant create on schema public to test2;

@connect test1/szoscar55!;

--step28:修改序列属主为test2;expect:成功
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 owner to test2;

@connect admin/szoscar55!;

--step29:验证修改是否生效;expect:成功(1 row)
select usename from pg_user where usesysid=(select relowner from pg_class where relname='seqopengauss_alter_sequence_permission_case0002_1');

--step30:回收test用户修改序列权限;expect:成功
revoke alter on public.seqopengauss_alter_sequence_permission_case0002_1 from test1; 
revoke test2 from test1;

@connect test1/szoscar55!;

--step31:修改序列最大值为100;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 maxvalue 100;

--step32:修改序列最小值为-25;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 minvalue -25;

--step33:修改序列步长为10;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 increment 10;

--step34:修改序列缓存值为5;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 cache 5;

--step35:修改序列起始值为2;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 start 2;

--step36:修改序列为非循环序列;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 nocycle;

--step37:修改序列下一个值为3;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 restart 3;

--step36:修改序列属主为omm;expect:报错:ERROR:permission denied
alter large sequence public.seqopengauss_alter_sequence_permission_case0002_1 owner to omm;

@connect admin/szoscar55!;

--step38:验证修改是否生效;expect:成功(1 row)
select * from seqopengauss_alter_sequence_permission_case0002_1;

--step39:验证修改是否生效;expect:成功(1 row)
select usename from pg_user where usesysid=(select relowner from pg_class where relname='seqopengauss_alter_sequence_permission_case0002_1');

--step40:清理环境;expect:成功
drop large sequence public.seqopengauss_alter_sequence_permission_case0002_1;
drop user test1 cascade;
drop user test2 cascade;