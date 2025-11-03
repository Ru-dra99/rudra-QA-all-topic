from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.common.keys import Keys
import time

# Set up the WebDriver
driver = webdriver.Chrome()  # Make sure chromedriver is in your PATH
driver.maximize_window()

# Navigate to the Odoo login page
driver.get("https://cb-enterprisers.odoo.com/web/login?redirect=%2Fodoo%3F")

# Wait for the page to load
time.sleep(2)

# Locate and enter the email
email_input = driver.find_element(By.ID, "login")
email_input.send_keys("rudra12@gmail.com")  # <-- Replace with actual email

# Locate and enter the password
password_input = driver.find_element(By.ID, "password")
password_input.send_keys("rudra")

# Click the login button
login_button = driver.find_element(By.XPATH, "//button[@type='submit']")
login_button.click()

# Wait to see the result
time.sleep(5)

# Optional: Close the browser
driver.quit()