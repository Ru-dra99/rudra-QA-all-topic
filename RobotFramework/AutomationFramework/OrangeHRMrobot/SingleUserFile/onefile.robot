*** Settings ***
Library    SeleniumLibrary
Library    Collections
Library    OperatingSystem
Library    String
Library    BuiltIn
Library    DateTime
Library    Process
Library    JSONLibrary
Library    pandas    WITH NAME    pd
Documentation    Fetch all OrangeHRM user records across pages and save to CSV & JSON

*** Variables ***
${URL}              https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${USERNAME}         Admin
${PASSWORD}         admin123
${BROWSER}          chrome
${CSV_FILE}         ${EXECDIR}/orangehrm_users.csv
${JSON_FILE}        ${EXECDIR}/orangehrm_users.json
${WAIT}             10s

*** Test Cases ***
Fetch All OrangeHRM Users And Save
    [Documentation]    Login to OrangeHRM, navigate to Admin → System Users, fetch all users, and save to files.
    Open Browser To OrangeHRM
    Login To OrangeHRM
    Go To Admin Page
    ${all_records}=    Fetch All Users From All Pages
    ${unique}=    Deduplicate Records    ${all_records}
    Save Records To CSV And JSON    ${unique}
    Close Browser
    Log To Console    ✅ Total ${len(${unique})} records saved successfully!


*** Keywords ***
Open Browser To OrangeHRM
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${WAIT}

Login To OrangeHRM
    Wait Until Element Is Visible    name:username    ${WAIT}
    Input Text    name:username    ${USERNAME}
    Input Text    name:password    ${PASSWORD}
    Click Button  xpath=//button[@type='submit']
    Wait Until Page Contains Element    xpath=//span[text()='Dashboard']    ${WAIT}
    Log To Console    ✅ Login successful.

Go To Admin Page
    Wait Until Element Is Visible    xpath=//span[text()='Admin']    ${WAIT}
    Click Element    xpath=//span[text()='Admin']
    Wait Until Page Contains Element    xpath=//div[@role='table']    ${WAIT}
    Sleep    1s
    Log To Console    ✅ Navigated to Admin Users table.

Fetch All Users From All Pages
    [Documentation]    Scrape all user records across multiple pages.
    ${records}=    Create List
    ${page}=    Set Variable    1
    :FOR    ${index}    IN RANGE    1    100
    \    Log To Console    --- Processing page ${page} ---
    \    Wait Until Page Contains Element    xpath=//div[@role='table']//div[@role='row']    ${WAIT}
    \    ${rows}=    Get WebElements    xpath=//div[@role='table']//div[@role='row']
    \    :FOR    ${row}    IN    @{rows}
    \        ${text}=    Get Text    ${row}
    \        Run Keyword If    "'Username' in '${text}'"    Continue For Loop
    \        ${parts}=    Split String    ${text}    \n
    \        ${username}=    Set Variable If    ${len(${parts})} >= 1    ${parts}[0]    ${EMPTY}
    \        ${role}=        Set Variable If    ${len(${parts})} >= 2    ${parts}[1]    ${EMPTY}
    \        ${emp}=         Set Variable If    ${len(${parts})} >= 3    ${parts}[2]    ${EMPTY}
    \        ${status}=      Set Variable If    ${len(${parts})} >= 4    ${parts}[3]    ${EMPTY}
    \        ${record}=    Create Dictionary    Username=${username}    User Role=${role}    Employee Name=${emp}    Status=${status}
    \        Append To List    ${records}    ${record}
    \    ${next_enabled}=    Run Keyword And Return Status    Element Should Be Enabled    css:button.oxd-pagination-page-item.oxd-pagination-next
    \    Run Keyword If    not ${next_enabled}    Exit For Loop
    \    Click Element    css:button.oxd-pagination-page-item.oxd-pagination-next
    \    Sleep    1.5s
    \    ${page}=    Evaluate    ${page} + 1
    [Return]    ${records}

Deduplicate Records
    [Arguments]    ${records}
    ${unique}=    Create List
    ${seen}=      Create List
    :FOR    ${r}    IN    @{records}
    \    ${key}=    Set Variable    ${r['Username']}-${r['Employee Name']}-${r['Status']}
    \    Run Keyword If    '${key}' not in ${seen}    Append To List    ${unique}    ${r}
    \    Run Keyword If    '${key}' not in ${seen}    Append To List    ${seen}    ${key}
    Log To Console    ✅ Deduplicated from ${len(${records})} to ${len(${unique})} records.
    [Return]    ${unique}

Save Records To CSV And JSON
    [Arguments]    ${records}
    ${df}=    Evaluate    __import__('pandas').DataFrame(${records})
    ${df.to_csv("${CSV_FILE}", index=False)}    Evaluate    ${df.to_csv("${CSV_FILE}", index=False)}
    ${json_text}=    Evaluate    __import__('json').dumps(${records}, ensure_ascii=False, indent=2)
    Create File    ${JSON_FILE}    ${json_text}
    Log To Console    ✅ Saved ${len(${records})} records to CSV and JSON.
