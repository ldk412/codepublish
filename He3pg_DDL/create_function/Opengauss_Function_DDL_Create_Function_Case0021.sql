-- @owner: opentestcase005
-- @date: 2020/8/6
-- @testpoint: 函数名长度测试
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop function if exists "abcdefghijklmnopqrstuvwxyz1234567891234567891234567891234567891a";
CREATE FUNCTION "abcdefghijklmnopqrstuvwxyz1234567891234567891234567891234567891a"(integer, integer) RETURNS integer
    AS 'select $1 + $2;'
    LANGUAGE SQL
    IMMUTABLE
    RETURNS NULL ON NULL INPUT;
/
select proname from pg_proc where proname='abcdefghijklmnopqrstuvwxyz1234567891234567891234567891234567891a';
drop function "abcdefghijklmnopqrstuvwxyz1234567891234567891234567891234567891a";