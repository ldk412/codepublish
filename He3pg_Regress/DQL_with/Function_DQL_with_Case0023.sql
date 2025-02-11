-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 25：corner case in which sub-WITH gets initialized first（预期成功）

-- corner case in which sub-WITH gets initialized first，预期成功
with recursive q as (
      select * from department
    union all
      (with x as (select * from q)
       select * from x)
    )
select * from q limit 24;