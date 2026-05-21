*** Settings ***
Library   SeleniumLibrary

*** Variables ***
${URL}    https://the-internet.herokuapp.com/login
${BROWSER}    Chrome
${USERNAME}    tomsmith
${PASSWORD}    SuperSecretPassword!


${PIZZA_URL}    http://127.0.0.1:8000/home/login/
${PIZZA_USERNAME}    student
${PIZZA_PASSWORD}    test123

*** Keywords ***
Login with Valid User
    Open Browser  ${URL}  ${BROWSER}
    Input Text    //input[@id='username']  ${USERNAME} 
    Input Text    name=password  ${PASSWORD}
    Click Button  css:button[type='submit']

Pizza Login with Valid User
    Open Browser    ${PIZZA_URL}    ${BROWSER}
    Input Text    id:username    ${PIZZA_USERNAME}
    Input Text    id:password    ${PIZZA_PASSWORD}
    Click Button    css:button[type='submit']
    