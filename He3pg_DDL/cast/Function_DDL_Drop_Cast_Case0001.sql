-- @testpoint: 指定参数if exists删除不存在的转换关系，给出notice不报错
-- @owner: fanfada

--step1:指定参数if exists删除不存在的转换关系;expect:给出notice不报错
drop cast if exists (time with time zone as integer) cascade;
