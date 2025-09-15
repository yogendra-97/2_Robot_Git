
*** Settings ***
Library    SeleniumLibrary

Test Teardown
# It runs after the test completion or at the end

*** Variables ***

${login_button}=    xpath://span[text()='Login']
${Ph_no}=   xpath://*[@id="container"]/div/div[3]/div/div[2]/div/form/div[1]/input
${OTP_button}=      xpath://button[text()='Request OTP']

*** Test Cases ***
Open Flipkart
    Open Browser    https://flipkart.com    chrome
    Login Page
Number Check
    Assertion

*** Keywords ***

Login Page
    click element   ${login_button}
    input text    ${ph_no}      8077716374
    click element    ${OTP_button}

Assertion
    ${Number}=    get value    xpath://*[@id="container"]/div/div[3]/div/div[2]/div/form/div[1]/input
    should be equal as integers    ${number}    8077716371
#   element attribute value should be    ${ph_no}     8077716371