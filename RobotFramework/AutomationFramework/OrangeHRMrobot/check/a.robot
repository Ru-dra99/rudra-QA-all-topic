*** Settings ***

Documentation     This suite validates login functionality for Admin and User roles.
Library           SeleniumLibrary
Library           BrowserLibrary
Resource          ../resources/LoginKeywords.robot
Variables         ../resources/testdata.py
Suite Setup       Open Browser To Login Page
Suite Teardown    Close All Browsers
Test Setup        Login As Admin
Test Teardown     Logout User
Force Tags        smoke    ui
Metadata          Project    HRMS Automation
Metadata          Tester     Chandra Sekhar Nayak

*** Variables ***

Define test data, URLs, credentials, constants

Purpose: Store all data values used in tests
You can define:
	• URLs
	• Credentials
	• Timeout values
	• File paths
	• API endpoints
🧩 Example:

*** Variables ***
${URL}              https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}          Chrome
${USERNAME}         Admin
${PASSWORD}         admin123
${TIMEOUT}          10s


*** Test Cases ***

Contain actual test steps (each test case defined here)

*** Keywords ***

Define reusable custom keywords (user-defined functions)

