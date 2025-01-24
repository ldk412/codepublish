-- @owner:ruanxiaodong
-- @testpoint:3.在事务中修改序列是否循环，部分测试点合理报错

-- step1:创建非循环序列，最小值为1，最大值为2，其他属性为默认值; expect:成功
DROP SEQUENCE IF EXISTS seqopengauss_alter_sequence_cycle_case0003_1;
CREATE SEQUENCE seqopengauss_alter_sequence_cycle_case0003_1 MINVALUE 1 MAXVALUE 2 NO CYCLE;

-- step2:激活当前序列; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0003_1');

-- step3:查看设置是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0003_1');

-- step4:查看设置是否生效; expect:报错:ERROR:reached maximum
SELECT nextval('seqopengauss_alter_sequence_cycle_case0003_1');

-- step5:在事务中修改序列为循环序列
BEGIN;
ALTER SEQUENCE seqopengauss_alter_sequence_cycle_case0003_1 CYCLE;
COMMIT;

-- step6:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0003_1');

-- step7:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0003_1');

-- step8:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0003_1');

-- step9:在事务中修改序列为非循环序列; expect:成功
BEGIN;
ALTER SEQUENCE seqopengauss_alter_sequence_cycle_case0003_1 NO CYCLE;
COMMIT;

-- step10:验证修改是否生效; expect:成功(1 row)
SELECT nextval('seqopengauss_alter_sequence_cycle_case0003_1');

-- step11:验证修改是否生效; expect:报错:ERROR:reached maximum
SELECT nextval('seqopengauss_alter_sequence_cycle_case0003_1');

-- step12:清理环境; expect:成功
DROP SEQUENCE seqopengauss_alter_sequence_cycle_case0003_1;