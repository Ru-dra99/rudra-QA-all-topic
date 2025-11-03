*** Settings ***
Library    SeleniumLibrary
Suite Setup    Open Browser To OrangeHRM
Suite Teardown    Close Browser

*** Variables ***
${URL}    https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${ADMIN_URL}    https://opensource-demo.orangehrmlive.com/web/index.php/admin/viewSystemUsers
${BROWSER}    Chrome
${USERNAME}    Admin
${PASSWORD}    admin123
${LOG IN PAGE TITLE}    OrangeHRM




*** Test Cases ***
OrangeHRM Login Test
    [Documentation]    Verify successful login to OrangeHRM demo site
    Wait Until Page Contains Element    xpath =//input[@name='username']    10s
    Input Text    name =username    ${USERNAME}
    Input Text    name = password   ${PASSWORD}
    Click Button    xpath = //button[@type='submit']
    Wait Until Page Contains Element    xpath=//span[text()='Dashboard']
    Title Should Be    ${LOG IN PAGE TITLE}
    Log To Console    Successfully Logged in to OrangeHRM
    
Go To Admin Page
    [Documentation]    Verify admin page is open or not.
    Wait Until Page Contains Element    xpath=//span[text()='Admin']
    Click Element    xpath=//span[text()='Admin']
    Should Contain    {ADMIN_URL}    admin
    
*** Keywords ***
Open Browser To OrangeHRM
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window