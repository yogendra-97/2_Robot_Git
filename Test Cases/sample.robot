
*** Settings ***

Library    SeleniumLibrary

*** Variables ***

*** Test Cases ***
LoginTest

    open browser         https://www.amazon.in/      chrome
    click element          id:c9vpn2-4ehte-intuzl-s1npl7
    click element          id:ap_email_login 8077716371
    close browser

*** Keywords ***