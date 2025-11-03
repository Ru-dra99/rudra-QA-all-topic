*** Settings ***
Library     SeleniumLibrary
Resource    ../resources/keywords.robot
Suite Setup    Open OrangeHRM And Login
Suite Teardown    Close Browser

*** Test Cases ***
Fetch OrangeHRM Users And Save
    Go To Admin Users Page
    Fetch All Users
