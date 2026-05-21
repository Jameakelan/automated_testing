*** Settings ***
Library    SeleniumLibrary


*** Variables ***
${INTERNET_URL}    https://the-internet.herokuapp.com/login
${BROWSER}    Chrome

${USERNAME_SUCCESS}    tomsmith
${PASSWORD_SUCCESS}    SuperSecretPassword!

${USERNAME_FAILED}    tomsmithhh
${PASSWORD_FAILED}    failedpassword

*** Test Cases ***
Open Browser Test case
    Login With Valid User
    Sleep    time_=5s
    Close Browser

Open Browser with Check Pass Test case
    Login With Valid User
    Sleep    time_=3s
    Page Should Contain     You logged into a secure area!
    Sleep    time_=3s
    Close Browser

Open Browser Login Failed
    Open Browser    ${INTERNET_URL}    ${BROWSER}
    Input Text      locator=//*[@id="username"]    text=${USERNAME_FAILED}
    Input Password    locator=//input[@id='password']    password=${PASSWORD_FAILED}
    Sleep    time_=5s
    Click Button    locator=//button[@type='submit']
    Sleep    time_=3s
    Page Should Contain    Your username is invalid!
    Close Browser

*** Keywords ***
Login With Valid User
    Open Browser    ${INTERNET_URL}    ${BROWSER}
    Input Text      locator=//*[@id="username"]    text=${USERNAME_SUCCESS}
    Input Password    locator=//input[@id='password']    password=${PASSWORD_SUCCESS}
    Sleep    time_=5s
    Click Button    locator=//button[@type='submit']