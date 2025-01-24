"""
Copyright (c) 2022 Huawei Technologies Co.,Ltd.

openGauss is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:

          http://license.coscl.org.cn/MulanPSL2

THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
"""
"""
Case Type   : ALTER PROCEDURE
Case Name   : 使用参数authid current_user修改存储过程为调用者执行权限
Create At   : 2022/05/11
Owner       : opentestcase004
Description :
    1.创建用户
    2.收回用户在public上的create权限
    3.创建存储过程
    4.使用参数authid current_user修改存储过程为调用者执行权限
    5.新建用户调用存储过程
    6.清理环境
Expect      :
    1.成功
    2.成功
    3.成功
    4.成功
    5.合理报错
    6.成功
History     :
"""

import os
import unittest
from yat.test import macro
from testcase.utils.Constant import Constant
from testcase.utils.CommonSH import CommonSH
from testcase.utils.Logger import Logger


class PROCEDURE(unittest.TestCase):
    def setUp(self):
        self.logger = Logger()
        self.logger.info(f'-----{os.path.basename(__file__)} start-----')
        self.primary_sh = CommonSH('PrimaryDbUser')
        self.Con = Constant()
        self.user = 'u_alter_procedure_0032'
        self.procedure = 'p_alter_procedure_0032'
        self.table = 't_alter_procedure_0032'

    def test_alter_procedure(self):
        step = 'step1:创建用户 expect:成功'
        self.logger.info(step)
        create_user = self.primary_sh.execut_db_sql(f'''
            drop user if exists {self.user} cascade;
            create user {self.user} with password '{macro.PASSWD_REPLACE}';
            ''')
        self.logger.info(create_user)
        self.assertIn(self.Con.DROP_ROLE_SUCCESS_MSG, create_user,
                      '执行失败' + step)
        self.assertIn(self.Con.CREATE_ROLE_SUCCESS_MSG, create_user,
                      '执行失败' + step)

        step = 'step2:收回用户在public上的create权限 expect:成功'
        self.logger.info(step)
        revoke_pri = self.primary_sh.execut_db_sql(
            f'''revoke create on schema public from {self.user};''')
        self.logger.info(revoke_pri)
        self.assertIn(self.Con.REVOKE_SUCCESS_MSG, revoke_pri, '执行失败' +
                      step)

        step = 'step3:创建procedure expect:成功'
        self.logger.info(step)
        create_pro = self.primary_sh.execut_db_sql(
            f'''create or replace procedure {self.procedure}()
            is
            var1 int:= 1;
            var2 int:= 2;
            begin
                drop table if exists public.{self.table};
                create table public.{self.table}(c_int int);
                insert into public.{self.table} values(var1),(var2);
            end;''')
        self.logger.info(create_pro)
        self.assertIn(self.Con.CREATE_PROCEDURE_SUCCESS_MSG, create_pro,
                      '执行失败' + step)

        step = 'step4:使用参数security invoker修改存储过程为调用者执行权限 ' \
               'expect:成功'
        self.logger.info(step)
        alter_procedure = self.primary_sh.execut_db_sql(
            f'''alter procedure {self.procedure}() authid current_user;''')
        self.logger.info(alter_procedure)
        self.assertIn(self.Con.ALTER_FUNCTION_SUCCESS_MSG, alter_procedure,
                      '执行失败' + step)

        step = 'step5:新建用户调用存储过程 expect:合理报错'
        self.logger.info(step)
        call_pro = self.primary_sh.execut_db_sql(
            f'''call {self.procedure}();''', sql_type=f" -U {self.user} -W "
            f"'{macro.PASSWD_REPLACE}'")
        self.logger.info(call_pro)
        self.assertIn('ERROR:  permission denied for schema public', call_pro, 
                      '执行失败' + step)

    def tearDown(self):
        step = 'step6:清理环境 expect:清理环境成功'
        self.logger.info(step)
        clean_environment = self.primary_sh.execut_db_sql(
            f'''drop user {self.user} cascade;
            drop procedure {self.procedure};''')
        self.logger.info(clean_environment)
        self.assertIn(self.Con.DROP_ROLE_SUCCESS_MSG, clean_environment,
                      '执行失败' + step)
        self.assertIn(self.Con.DROP_PROCEDURE_SUCCESS_MSG, clean_environment,
                      '执行失败' + step)
        self.logger.info(f'-----{os.path.basename(__file__)} end-----')
