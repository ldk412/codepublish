

-- @testpoint: 添加字段，先指定数据类型为text，并且定义约束为unique,再次更新列属性为clob，约束为unique，合理报错
-- @owner: yuchen

drop table if exists t1;
create table t1(a int);
--expect:成功
alter table t1 add c text unique;
--expect:失败
alter table t1 add c text unique;
drop table if exists t1;
