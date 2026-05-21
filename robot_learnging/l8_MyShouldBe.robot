*** Settings ***
Resource    ./resources/login_resources.robot

*** Test Cases ***
Test assert should be
    Login with Valid User
    Element Text Should Be     //*[@id="content"]/div/a     Logout