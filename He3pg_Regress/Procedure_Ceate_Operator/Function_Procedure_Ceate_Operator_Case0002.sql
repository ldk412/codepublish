-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang

-- 创建 widget 类型
CREATE TYPE widget AS (
                          x int,
                          y int,
                          size int
                      );
-- 预期结果：成功
-- 创建 pt_in_widget 函数
CREATE FUNCTION pt_in_widget(point, widget)
    RETURNS boolean AS $$
SELECT $1[0] BETWEEN $2.x AND ($2.x + $2.size)
           AND $1[1] BETWEEN $2.y AND ($2.y + $2.size);
$$ LANGUAGE SQL IMMUTABLE;
-- 预期结果：成功

-- 创建带有交换子和否定子的操作符
CREATE OPERATOR <% (
   leftarg = point,
   rightarg = widget,
   procedure = pt_in_widget,
   commutator = >% ,
   negator = >=%
);
-- 预期结果：成功