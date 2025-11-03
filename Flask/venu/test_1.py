import unittest
import requests
import json

BASE_URL = " http://127.0.0.1:5000"
SIGNUP_URL = f"{BASE_URL}/signup"
LOGIN_URL = f"{BASE_URL}/login"
API_URL = f"{BASE_URL}/api/data"

class TestFlaskApi:

    @classmethod
    def setUpClass(cls):
        cls.username = 'testuser'
        cls.password = 'testpass'
        cls.token = None

        # signup (if user exists, it will pass)
        requests.post(SIGNUP_URL, data={
            "username": cls.username,
            "password": cls.password
        })

        # login and extract token
        login_response = requests.post(LOGIN_URL,data={
            "username": cls.username,
            "password": cls.password
        })

        # parse token from response json

        # if 'application/json' in login_response.headers.get('Content-Type',''):
        #    try:
        #        data = login_response.json()
        #        print(data)
        #    except json.JSONDecodeError:
        #        print("Response content is no valid json")
        # else:
        #     print("Response is not json",login_response.text)

        print(login_response.text)

        # print(login_response.json().get("access_token"))

        # assert cls.token is None,'Token could not be retrieved'
        # print(cls.token)

        cls.header = {"Authorization":None}
        print(cls.header)

obj = TestFlaskApi
obj.setUpClass()