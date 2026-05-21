*** Settings ***
Library    SeleniumLibrary

Test Setup       Open Login Page
Test Teardown    Close Browser


*** Variables ***
${URL}              http://127.0.0.1:8000/home/login/
${BROWSER}          chrome

${VALID_USER}       student
${VALID_PASS}       test123

${INVALID_USER}     username1
${INVALID_PASS}     1234


*** Test Cases ***
Login Page Should Display Correctly
    Page Should Contain    Login
    Page Should Contain    Username
    Page Should Contain    Password
    Element Should Be Visible    name:username
    Element Should Be Visible    name:password
    Element Should Be Visible    xpath://button[normalize-space()='Login']


User Can Login With Valid Credentials
    Input Login Form    ${VALID_USER}    ${VALID_PASS}
    Submit Login Form

    Wait Until Location Does Not Contain    /home/login/    10s


User Cannot Login With Invalid Credentials
    Input Login Form    ${INVALID_USER}    ${INVALID_PASS}
    Submit Login Form

    Wait Until Page Contains    failed login    10s


User Cannot Login With Empty Username
    Input Login Form    ${EMPTY}    ${VALID_PASS}
    Submit Login Form

    Location Should Contain    /home/login/


User Cannot Login With Empty Password
    Input Login Form    ${VALID_USER}    ${EMPTY}
    Submit Login Form

    Location Should Contain    /home/login/


*** Keywords ***
Open Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    name:username    10s


Input Login Form
    [Arguments]    ${username}    ${password}
    Input Text        name:username    ${username}
    Input Password    name:password    ${password}


Submit Login Form
    Click Button    xpath://button[normalize-space()='Login']