-- @testpoint: 建立已存在的ASSIGNMENT的I/O转换关系，合理报错
-- @owner: fanfada

--step1:建立ASSIGNMENT的I/O转换关系;expect:合理报错
drop cast if exists (text as time without time zone) cascade;
create cast (text as time without time zone) with inout as assignment;
create cast (text as time without time zone) with inout as assignment;

--step2:清理环境;expect:清理成功
drop cast if exists (text as time without time zone) cascade;
