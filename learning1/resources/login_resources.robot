*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${INTERNET_URL}    https://the-internet.herokuapp.com/login
${BROWSER}    Chrome

${USERNAME_SUCCESS}    tomsmith
${PASSWORD_SUCCESS}    SuperSecretPassword!



${PIZZA_URL}    https://automatedtestweb.vercel.app/home/login?next=%2F
${PIZZA_USERNAME}    student
${PIZZA_PASSWORD}    test123

*** Keywords ***
Login With Valid User
    Open Browser    ${INTERNET_URL}    ${BROWSER}
    Input Text      locator=//*[@id="username"]    text=${USERNAME_SUCCESS}
    Input Password    locator=//input[@id='password']    password=${PASSWORD_SUCCESS}
    Sleep    time_=5s
    Click Button    locator=//button[@type='submit']


Pizza With Valid User
    Open Browser    ${PIZZA_URL}    ${BROWSER}
    Input Text    locator=//input[@id='username']    text=${PIZZA_USERNAME}
    Input Password    locator=//input[@id='password']   password=${PIZZA_PASSWORD}
    Click Button    locator=//button[@type='submit']