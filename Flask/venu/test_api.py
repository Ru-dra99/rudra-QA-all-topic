import unittest
import requests
import json



BASE_URL = "http://127.0.0.1:5000"
SIGNUP_URL = f"{BASE_URL}/signup"
LOGIN_URL = f"{BASE_URL}/login"
API_URL = f"{BASE_URL}/api/data"

class TestFlaskApi(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.username = 'testuser'
        cls.password = 'testpass'
        cls.token = None

        #signup (if user exists, it will pass)
        requests.post(SIGNUP_URL,data={
            "username":cls.username,
            "password":cls.password
        })

        #login and extract token
        login_response = requests.post(LOGIN_URL,data={
            "username":cls.username,
            "password":cls.password
        })

        #parse token from response json

        assert cls.token is None,'Token could not be retrieved'

        cls.header = {"Authorization":f"Bearer {cls.token}"}



    def test_post_data(self):
        payload = {"title":"This is a sample post data",'body':'ok'}
        response = requests.post(API_URL,headers=self.header,json=payload)
        self.assertEqual(response.status_code,200)
        print('post',response.json())

    # def test_get_data(self):
    #     response = requests.get(API_URL,headers=self.header)
    #     self.assertEqual(response.status_code,200)
    #     print('GET:-',response.json())


if _name_ == '_main_':
    unittest.main()