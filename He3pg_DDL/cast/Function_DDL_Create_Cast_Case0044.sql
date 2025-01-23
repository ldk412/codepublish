-- @testpoint: 建立已存在的implicit二进制转换关系，合理报错
-- @owner: fanfada

--step1:建立二进制强转关系;expect:合理报错
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function as implicit;
create cast (abstime as reltime) without function as implicit;

--step2:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
