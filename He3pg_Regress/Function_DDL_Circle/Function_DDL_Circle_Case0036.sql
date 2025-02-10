-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例36: 测试 circle 类型的定义相切操作。预期结果：成功
--Step 1: 使用测试用例20中的表和数据
--（无需重复创建表和插入数据，直接使用测试用例20中的表）

--Step 2: 定义 ## 操作符用于计算两个圆之间的切线：
CREATE OR REPLACE FUNCTION circle_tangent(circle, circle)
    RETURNS float8 AS $$
DECLARE
    c1 alias for $1;
    c2 alias for $2;
    dx float8;
    dy float8;
    d float8;
    r1 float8;
    r2 float8;
    tangent float8;
BEGIN
    dx := c2.center[0] - c1.center[0];
    dy := c2.center[1] - c1.center[1];
    d := sqrt(dx * dx + dy * dy);
    r1 := c1.radius;
    r2 := c2.radius;
    tangent := (r1 * r2) / d;
    RETURN tangent;
END;
$$ LANGUAGE plpgsql;

CREATE OPERATOR ## (
    PROCEDURE = circle_tangent,
    LEFTARG = circle,
    RIGHTARG = circle,
    COMMUTATOR = ##
    );
INSERT INTO CIRCLE_TBL (f1) VALUES
                                ('<(0,0),1>'),
                                ('<(2,0),1>');





