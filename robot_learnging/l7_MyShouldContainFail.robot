*** Settings ***
Resource    ./resources/login_resources.robot

*** Test Cases ***
Test assert text fail
    Login with Valid User
    Page Should Contain    Secure Area Fail
    Sleep    5s