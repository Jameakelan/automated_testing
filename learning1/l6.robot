*** Settings ***
Resource    ./resources/login_resources.robot


*** Test Cases ***
Assert Login Success Test case
    Login With Valid User
    Element Should Be Visible    locator=//h2[normalize-space()='Secure Area']    message=Secure Area
    Sleep    time_=3s
    Close Browser