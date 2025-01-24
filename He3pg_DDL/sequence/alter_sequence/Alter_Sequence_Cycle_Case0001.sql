-- @owner:ruanxiaodong
-- @testpoint:1.将序列由循环改为非循环，部分测试点合理报错

-- step1:创建循环序列，最小值为1，最大值为2，其他属性为默认值; expect:成功
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_cycle_case0001_1;
CREATE SEQUENCE seqopengauss_alter_sequence_cycle_case0001_1 MINVALUE 1 MAXVALUE 2 CYCLE;

-- step2:激活当前序列; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0001_1');

-- step3:查看循环是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0001_1');

-- step4:查看循环是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0001_1');

-- step5:修改序列为非循环; expect:成功
ALTER SEQUENCE seqopengauss_alter_sequence_cycle_case0001_1 NO CYCLE;

-- step6:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0001_1');

-- step7:验证修改是否生效; expect:报错:ERROR:reached maximum
SELECT nextval('seqopengauss_alter_sequence_cycle_case0001_1');

-- step8:清理环境; expect:成功
DROP SEQUENCE seqopengauss_alter_sequence_cycle_case0001_1;