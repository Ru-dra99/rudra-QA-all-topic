import json
import time
import pytest
import allure

from selenium.webdriver.common.by import By
from selenium.webdriver.support import expected_conditions as EC

import os
import sys

current_dir = os.path.dirname(os.path.abspath(__file__))
# Construct path to 'utils' folder
src_path = os.path.join(current_dir, 'orangehrm_pytest')
# Add it to sys.path so Python can find it
sys.path.append(src_path)

from TREENETRA_AT_21.AutomationFramework.orangehrm_pytest.conftest import do_login, fetch_all_records, save_to_files

def pytest_generate_tests(metafunc):
    """Parameterize test with users.json data."""
    if "user" in metafunc.fixturenames:
        data_path = os.path.join(os.path.dirname(__file__), "..", "data", "users.json")
        with open(data_path, "r", encoding="utf-8") as f:
            users = json.load(f)
        metafunc.parametrize("user", users, ids=[u["id"] for u in users])


def test_admin_login_and_fetch(user, login_logout):
    """Run login + record fetch for positive and negative scenarios."""
    driver, wait, logged_in = login_logout
    username = user["username"]
    password = user["password"]
    test_type = user["type"]

    with allure.step(f"Attempt login as {username} ({test_type})"):
        success = do_login(driver, wait, username, password)
        if success:
            logged_in["status"] = True

    # ✅ Positive Case
    if test_type == "positive":
        assert success, f"Expected successful login for user: {username}"

        with allure.step("Navigate to Admin > System Users"):
            wait.until(EC.element_to_be_clickable((By.XPATH, "//span[text()='Admin']"))).click()
            time.sleep(1)

        with allure.step("Fetch user records"):
            records = fetch_all_records(driver, wait)
            assert len(records) > 0, "No records found in Admin table"
            allure.attach(json.dumps(records[:5], indent=2),
                          name="sample_records",
                          attachment_type=allure.attachment_type.JSON)

        with allure.step("Save to JSON and CSV"):
            csv_file, json_file = save_to_files(records)
            allure.attach.file(csv_file, name="CSV_Data", attachment_type=allure.attachment_type.CSV)
            allure.attach.file(json_file, name="JSON_Data", attachment_type=allure.attachment_type.JSON)

    # ❌ Negative Cases
    else:
        with allure.step("Validate login failure"):
            try:
                error_message = driver.find_element(By.XPATH, "//p[contains(@class,'oxd-alert-content-text')]").text
            except Exception:
                error_message = ""
            dashboard = driver.find_elements(By.XPATH, "//span[text()='Dashboard']")
            assert not dashboard, f"Unexpectedly logged in with invalid credentials: {username}"
            assert error_message != "", "No error message displayed for invalid credentials"
            allure.attach(error_message, name="Error_Message", attachment_type=allure.attachment_type.TEXT)