*** Settings ***
Library   SeleniumLibrary


*** Variables ***
${URL}    https://the-internet.herokuapp.com/login
${BROWSER}    Chrome
${USERNAME}    tomsmith
${PASSWORD}    SuperSecretPassword!

*** Test Cases ***
Test case open browser
    Open Browser  ${URL}  ${BROWSER}
    Input Text    //input[@id='username']  ${USERNAME} 
    Input Text    name=password  ${PASSWORD}
    Click Button  css:button[type='submit']
    Sleep    5s
    Close Browser