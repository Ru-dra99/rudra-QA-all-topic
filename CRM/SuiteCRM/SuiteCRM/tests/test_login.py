import pytest
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC

@pytest.fixture(scope="module")
def setup():
    driver = webdriver.Chrome()
    driver.maximize_window()
    driver.implicitly_wait(10)
    yield driver
    driver.quit()

def test_suitecrm_login(setup):
    driver = setup
    driver.get("https://demo.suiteondemand.com/index.php?module=Users&action=Login")

    # Step 1: Fill in login form
    driver.find_element(By.ID, "user_name").send_keys("will")
    driver.find_element(By.ID, "username_password").send_keys("will")
    driver.find_element(By.NAME, "Login").click()

    # Step 2: Wait and verify login success
    WebDriverWait(driver, 10).until(
        EC.presence_of_element_located((By.ID, "toolbar"))
    )