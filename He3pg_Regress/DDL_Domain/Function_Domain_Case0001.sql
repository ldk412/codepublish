-- @testpoint: Regress, Function, Domain
-- @owner: zhangtao 
-- 创建域
create domain domaindroptest int4;

-- 给域添加注释
comment on domain domaindroptest is 'About to drop this..';

-- 创建依赖于该域的类型
create domain dependenttypetest domaindroptest;

-- 尝试删除域，预期失败（因为存在依赖类型）
drop domain domaindroptest;  --fail

-- 强制删除域及其依赖
drop domain domaindroptest cascade;

-- 再次尝试删除已删除的域，预期失败
drop domain domaindroptest cascade;  --fail