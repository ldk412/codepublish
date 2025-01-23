-- @testpoint: 创建角色并设置其密码的失效时间;expect:成功
-- @owner:ruanxiaodong
drop ROLE if exists miriam;

CREATE ROLE miriam WITH LOGIN PASSWORD 'Bigdata@123' VALID UNTIL '2026-01-01';
drop ROLE if exists miriam;