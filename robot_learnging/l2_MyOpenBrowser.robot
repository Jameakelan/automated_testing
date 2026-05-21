*** Settings ***
Library   SeleniumLibrary

*** Test Cases ***
Test case open browser
    Open Browser  https://the-internet.herokuapp.com/login  Chrome
    Input Text    //input[@id='username']  tomsmith
    Input Text    name=password  SuperSecretPassword!
    Click Button  css:button[type='submit']
    Sleep    5s
    Close Browser