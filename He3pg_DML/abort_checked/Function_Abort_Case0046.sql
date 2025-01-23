-- @testpoint: 匿名块case...when中使用rollback，合理报错
-- @owner: fanfada

--step1:建表;expect:成功
drop table if exists t_abort_046;
create table t_abort_046
(
    id int
);
--step2:匿名块case...when;expect:失败
do
$$
    declare
        p1 INT := 6;
    begin
        case when p1 < 5 then -- 如果p1小于5，则插入p1值
        insert into t_abort_046 values (p1);
             else -- 如果p1不小于5，则插入p1+1的值，并通过引发异常来模拟回滚
             insert into t_abort_046 values (p1 + 1);
             rollback; end case;
    exception
        when others then
            -- 捕获所有异常，输出 SQLSTATE 和错误信息
            raise notice 'Error state: %', SQLSTATE;
            raise notice 'Error message: %', SQLERRM;
    end
$$;
/
select *
from t_abort_046;
--step3:环境清理;expect:成功
drop table t_abort_046;
