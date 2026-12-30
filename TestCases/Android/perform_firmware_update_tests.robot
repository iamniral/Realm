*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource
#Resource         ../Resources/Firmware_keywords.resource
#Library     SerialLibrary    # Add this line

Suite Setup       Suite And Device Setup
Suite Teardown    Suite And Device Teardown

*** Test Cases ***
Verify the Firmware Update Status Success or No Update Needed or Failed 
    [Documentation]     Test case to Verify the Firmware Update Status Success or No Update Needed or Failed
    [Tags]    smoke
#    Switch To The Testing Endpoint
#    Login Mobile App
    Ensure Testing Endpoint And Login
    Perform Firmware Update Process
    Verify Firmware Update And AT Aggregate Version
    Verify Nordic Version vs Mobile app fw version
   
   
