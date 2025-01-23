-- @testpoint: 源类型与目标类型物理存储不一致，建立二进制强转关系。合理报错
-- @owner: fanfada

--step1:建立二进制强转关系;expect:合理报错
drop cast if exists (integer as date) cascade;
create cast (integer as date) without function as implicit;
create cast (integer as date) without function as assignment;
create cast (integer as date) without function;
