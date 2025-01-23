-- @testpoint:只有一个参数，指定参数模式是null,合理报错
-- @owner: lvweijie

    CREATE  FUNCTION g_testfun3 (i null integer) RETURNS integer AS $$
        BEGIN
                RETURN i + 1;
        END;
$$ LANGUAGE plpgsql;
/