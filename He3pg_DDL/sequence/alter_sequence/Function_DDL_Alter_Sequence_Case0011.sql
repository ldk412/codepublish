-- @owner:ruanxiaodong
-- @testpoint: 创建时设置CYCLE 修改cache 合理报错

--创建序列
drop sequence if exists test_seq_011;
CREATE sequence test_seq_011 minvalue 1 maxvalue 10  cycle;
drop table if exists table_seq_011 cascade;
create table table_seq_011(id int);

--修改cache*步长 小于最小值 期望：修改失败 合理报错
alter sequence test_seq_011 cache -10;

--修改cache*步长 大于最大值 期望：修改成功
alter sequence test_seq_011 cache 15;

--修改cache*步长 大于最小值小于最大值 期望：修改成功
alter sequence test_seq_011 cache 15;

--清理环境
drop table if exists table_seq_011 cascade;
drop sequence if exists test_seq_011;