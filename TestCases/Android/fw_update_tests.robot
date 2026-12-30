*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource

Suite Setup       Suite And Device Setup
Suite Teardown    Suite And Device Teardown

*** Test Cases ***
Verify The User Can Perform Nordic Firmware Update
    [Documentation]     To Verify that the user is able to Perform Nordic Firmware Update - Success.
    [Tags]    smoke
#    Switch To The Testing Endpoint
#    Login Mobile App
    Ensure Testing Endpoint And Login
    Perform Firmware Update Process
    Verify Firmware Update And AT Aggregate Version
    Verify Nordic Version vs Mobile app fw version
