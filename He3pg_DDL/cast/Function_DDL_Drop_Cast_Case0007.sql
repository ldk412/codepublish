-- @testpoint: 删除系统转换关系，合理报错
-- @owner: fanfada

--step1:删除系统转换关系;expect:合理报错
drop cast if exists(text as varchar) restrict;
drop cast if exists(integer as varchar) cascade;
drop cast if exists(text as date);
