# -*- coding = utf-8 -*-
# @Time : 2024/8/20/星期二 15:44
# @Author: fanfada@cmss.chinamobile.com
# @File: apitest.py
# @Software: PyCharm
import requests
import random
import time
import string
from datetime import datetime
from datetime import datetime, timedelta

# 定义接口的 URL
#api_url1 = "https://console.ecloud.10086.cn/api/web/he3db-pg/apps/v1/he3db/clusters/list?pageSize=10&page=1&zone=&clusterName="
#api_url = "https://console.ecloud.10086.cn/api/web/he3db-pg/apps/v1/he3db/clusters/rename/1513d71b1adf4a1f99119b2ec837484a"
#api_url2 = "https://console.ecloud.10086.cn/api/web/he3db-pg/apps/v1/he3db/clusters/detail/628af993e2cd4a1fb2bac1a59591c396"
#api_url3 = "https://console.ecloud.10086.cn/api/web/he3db-pg/apps/v1/he3db/clusters/detail/380dd02ad0ea451c9c2291b8d257464c"
#api_url4 = "https://ecloud.10086.cn/api/web/he3db-d/api/v1/goldendb/instance/18287389781558681610dw6hv4p4t0jl/components"

# 如果API需要额外的头信息，可以通过headers提供
headers = {
    'Pool-Id': 'CIDC-RP-25',
    'Cookie': 'CMECLOUDTOKEN=17b538a0ab164a95a6bb63b77334850e',
    'Userid': 'CIDC-U-e467f6d725b941fea40f3ea42a841b8b'
}

def get_timestamp(time_str, time_format='%Y-%m-%d %H:%M:%S'):
    # 解析时间字符串为 datetime 对象
    dt = datetime.strptime(time_str, time_format)
    # 转换为时间戳
    timestamp = int(time.mktime(dt.timetuple()))
    return timestamp * 1000


def timestamp_to_time(timestamp, time_format='%Y-%m-%d %H:%M:%S.%f'):
    # 将时间戳（单位为秒）转换为包含毫秒的 datetime 对象
    dt = datetime.fromtimestamp(timestamp / 1000.0)
    # 格式化 datetime 对象为时间字符串
    time_str = dt.strftime(time_format)
    return time_str


def toggle_value(value):
    if value == 0:
        return 2
    elif value == 2:
        return 0
    else:
        return value


def generate_time_now():
    # 获取当前时间
    current_time = datetime.now()
    # 格式化时间为 yyyy-MM-dd HH:mm:ss
    current_time_str = current_time.strftime("%Y-%m-%d %H:%M:%S")
    return current_time_str


def generate_time_1d():
    # 获取当前时间
    current_time = datetime.now()
    # 计算一天前的时间
    one_day_ago = current_time - timedelta(days=1)
    # 格式化时间为 yyyy-MM-dd HH:mm:ss
    one_day_ago_str = one_day_ago.strftime("%Y-%m-%d %H:%M:%S")
    return one_day_ago_str



def generate_timeStamp_now():
    now = datetime.now()
    timestamp = int(time.mktime(now.timetuple()))
    print("当前时间的时间戳:", timestamp)
    # 将时间戳转换为 datetime 对象
    dt_object = datetime.fromtimestamp(timestamp)

    # 打印可读的时间
    print("时间戳对应的时间:", dt_object.strftime('%Y-%m-%d %H:%M:%S'))
    return timestamp



def generate_timeStamp_1h():
    now = datetime.now()
    timestamp = int(time.mktime(now.timetuple())) - 3600
    print("当前时间的时间戳:", timestamp)
    # 将时间戳转换为 datetime 对象
    dt_object = datetime.fromtimestamp(timestamp)

    # 打印可读的时间
    print("时间戳对应的时间:", dt_object.strftime('%Y-%m-%d %H:%M:%S'))
    return timestamp



def generate_timeStamp_1d():
    now = datetime.now()
    timestamp = int(time.mktime(now.timetuple())) - 86400
    print("当前时间的时间戳:", timestamp)
    # 将时间戳转换为 datetime 对象
    dt_object = datetime.fromtimestamp(timestamp)

    # 打印可读的时间
    print("时间戳对应的时间:", dt_object.strftime('%Y-%m-%d %H:%M:%S'))
    return timestamp



def generate_name(min_length=6, max_length=10):
    # 确保最小长度和最大长度都符合要求
    if min_length < 6 or max_length > 64 or min_length > max_length:
        raise ValueError("Invalid length constraints")
    # 生成随机长度，减去前缀长度
    length = random.randint(min_length, max_length)
    remaining_length = length - 5  # 4 是 "test" 的长度
    # 生成名称的前缀
    prefix = "test_"
    # 生成名称的中间部分（小写字母、数字或下划线）
    middle_chars = ''.join(random.choices(string.ascii_lowercase + string.digits + '_', k=remaining_length - 1))
    # 生成名称的最后部分（字母或数字结尾）
    last_char = random.choice(string.ascii_lowercase + string.digits)
    # 组合成完整名称
    name = prefix + middle_chars + last_char
    return name


end_time = None


def onsuccess(api_url):
    global end_time
    start_time = time.time()
    try:
        while True:
            response = requests.get(api_url, headers=headers)
            response.raise_for_status()  # 确保请求成功
            data = response.json()  # 解析 JSON 响应
            # print(data)
            if data.get('body').get('instanceStatus') != "Running":
                print(
                    f"实例{data.get('body').get('instanceId')}状态是：{data.get('body').get('instanceStatus')}")
                # print(f"等待5秒，查询实例{data.get('body').get('clusters')[0].get('clusterId')}状态......")
                time.sleep(30)
                end_time = time.time()
                response_time = end_time - start_time
                print(f"目前耗时为{round(response_time, 2)}秒")
            else:
                print(
                    f"实例{data.get('body').get('instanceId')}状态为{data.get('body').get('instanceStatus')}，退出循环")
                break
    except requests.RequestException as e:
        print(f"GET 请求失败：{e}")



def onsuccessOne(api_url):
    global end_time
    start_time = time.time()
    try:
        while True:
            response = requests.get(api_url, headers=headers)
            response.raise_for_status()  # 确保请求成功
            data = response.json()  # 解析 JSON 响应
            print(data)
            if data.get('body').get('instanceStatus') != "Running":
                print(f"实例{data.get('body').get('instanceId')}状态是：{data.get('body').get('instanceStatus')}")
                # print(f"等待5秒，查询实例{data.get('body').get('clusters')[0].get('clusterId')}状态......")
                time.sleep(30)
                end_time = time.time()
                response_time = end_time - start_time
                print(f"目前耗时为{round(response_time, 2)}秒")
            else:
                print(
                    f"实例{data.get('body').get('instanceId')}状态是：{data.get('body').get('instanceStatus')}，退出循环")
                end_time = time.time()
                response_time = end_time - start_time
                print(f"目前耗时为{round(response_time, 2)}秒")
                break
    except requests.RequestException as e:
        print(f"GET 请求失败：{e}")



def onsuccessPost(api_url):
    global end_time
    start_time = time.time()
    payload = {
        "filter": {
            "instanceId": "",
            "instanceName": ""
        },
        "page": 1,
        "pageSize": 10
    }
    try:
        while True:
            response = requests.post(api_url, json=payload, headers=headers)
            response.raise_for_status()  # 确保请求成功
            data = response.json()  # 解析 JSON 响应
            # print(data)
            if data.get('body').get('list')[0].get('instanceStatus') != "Running":
                print(
                    f"实例{data.get('body').get('list')[0].get('instanceId')}状态是：{data.get('body').get('list')[0].get('instanceStatus')}")
                # print(f"等待5秒，查询实例{data.get('body').get('clusters')[0].get('clusterId')}状态......")
                time.sleep(30)
                end_time = time.time()
                response_time = end_time - start_time
                print(f"目前耗时为{round(response_time, 2)}秒")
            else:
                print(
                    f"实例{data.get('body').get('list')[0].get('instanceId')}状态为{data.get('body').get('list')[0].get('instanceStatus')}，退出循环")
                break
    except requests.RequestException as e:
        print(f"GET 请求失败：{e}")



# 发送 GET 请求
def get_request(api_url):
    try:
        response = requests.get(api_url, headers=headers)
        response.raise_for_status()  # 确保请求成功
        data = response.json()  # 解析 JSON 响应
        print("GET 请求成功，响应数据：")
        print(data)
        #print(data.get('body'))
    except requests.RequestException as e:
        print(f"GET 请求失败：{e}")



# 发送 POST 请求
def post_request(api_url):
    payload = {
        "filter": {
            "instanceId": "",
            "instanceName": ""
        },
        "page": 1,
        "pageSize": 10
    }
    try:
        response = requests.post(api_url, json=payload, headers=headers)
        response.raise_for_status()  # 确保请求成功
        data = response.json()  # 解析 JSON 响应
        print("POST 请求成功，响应数据：")
        print(data)
        return data.get('body').get('list')[0].get('instanceId')
        #print(data.get('state'))
    except requests.RequestException as e:
        print(f"POST 请求失败：{e}")


def get_Node_status(api_url, node):
    try:
        response = requests.get(api_url, headers=headers)
        response.raise_for_status()  # 确保请求成功
        data = response.json()  # 解析 JSON 响应
        print("GET 请求成功，响应数据：")
        #print(data)
        if node == "DN":
            componentStatus = data.get('body').get('dnInfos')[0].get('componentStatus')
            print(f"DN {data.get('body').get('dnInfos')[0].get('componentId')}:{data.get('body').get('dnInfos')[0].get('componentStatus')}")
            return componentStatus != 200
        if node == "CN":
            componentStatus = data.get('body').get('cnInfos')[0].get('componentStatus')
            print(f"CN {data.get('body').get('cnInfos')[0].get('componentId')}:{data.get('body').get('dnInfos')[0].get('componentStatus')}")
            return componentStatus != 200
    except requests.RequestException as e:
        print(f"GET 请求失败：{e}")


def get_Node_status2(api_url, node):
    try:
        response = requests.get(api_url, headers=headers)
        response.raise_for_status()  # 确保请求成功
        data = response.json()  # 解析 JSON 响应
        print("GET 请求成功，响应数据：")
        #print(data)
        if node == "DN":
            componentStatus = data.get('body').get('dnInfos')[0].get('componentStatus')
            print(f"DN {data.get('body').get('dnInfos')[0].get('componentId')}:{data.get('body').get('dnInfos')[0].get('componentStatus')}")
            return componentStatus == 200
        if node == "CN":
            componentStatus = data.get('body').get('cnInfos')[0].get('componentStatus')
            print(f"CN {data.get('body').get('cnInfos')[0].get('componentId')}:{data.get('body').get('cnInfos')[0].get('componentStatus')}")
            return componentStatus == 200
    except requests.RequestException as e:
        print(f"GET 请求失败：{e}")


# 主函数
if __name__ == "__main__":
    print("执行 GET 请求：")
    get_request(api_url1)

    print("\n执行 POST 请求：")
    post_request(api_url)
