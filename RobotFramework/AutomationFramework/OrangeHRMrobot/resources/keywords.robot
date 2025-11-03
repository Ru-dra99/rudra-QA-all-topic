*** Settings ***
Library    SeleniumLibrary
Library    ../libraries/SaveLibrary.py
Variables  variables.robot

*** Keywords ***

Open OrangeHRM And Login
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    name:username    ${WAIT}
    Input Text    name:username    ${USERNAME}
    Input Text    name:password    ${PASSWORD}
    Click Button  xpath=//button[@type='submit']
    Wait Until Page Contains Element    xpath=//span[text()='Dashboard']    ${WAIT}
    Log To Console    ✅ Login successful.

Go To Admin Users Page
    Wait Until Element Is Visible    xpath=//span[text()='Admin']    ${WAIT}
    Click Element    xpath=//span[text()='Admin']
    Wait Until Page Contains Element    xpath=//div[@role='table']    ${WAIT}
    Sleep    1s
    Log To Console    ✅ Navigated to Admin Users table.

Fetch All Users
    [Documentation]    Fetch all users across pages and save to files.
    ${records}=    Create List
    ${page}=    Set Variable    1

    :FOR    ${index}    IN RANGE    1    100
    \    Log To Console    --- Processing page ${page} ---
    \    ${rows}=    Get WebElements    xpath=//div[@role='table']//div[@role='row']
    \    ${page_records}=    Create List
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
    \    Log To Console    Collected ${len(${page_records})} rows from page ${page}
    \    ${next_btn}=    Run Keyword And Return Status    Element Should Be Enabled    css:button.oxd-pagination-page-item.oxd-pagination-next
    \    Run Keyword If    not ${next_btn}    Exit For Loop
    \    Click Element    css:button.oxd-pagination-page-item.oxd-pagination-next
    \    Sleep    1s
    \    ${page}=    Evaluate    ${page} + 1

    ${unique}=    Remove Duplicate Records    ${records}
    Save Records To Files    ${unique}    ${CSV_FILE}    ${JSON_FILE}
    Log To Console    ✅ Total ${len(${unique})} records saved to CSV and JSON.
