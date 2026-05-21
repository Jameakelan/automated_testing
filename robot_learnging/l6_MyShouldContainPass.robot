*** Settings ***
Resource    ./resources/login_resources.robot

*** Test Cases ***
Test assert text
    Login with Valid User
    Page Should Contain    Secure Area
    Sleep    5s