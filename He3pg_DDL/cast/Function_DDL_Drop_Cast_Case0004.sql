

-- @testpoint: 不指定参数if exists删除不存在的转换关系，合理报错


--step1:删除不存在的转换关系;expect:合理报错
drop cast if exists(time with time zone as integer);
drop cast if exists(text as time with time zone);
drop cast if exists(abstime as reltime);
drop cast(time with time zone as integer);
drop cast(text as time with time zone);
drop cast(abstime as reltime);
