*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource

Test Setup        Start Realm Application
Test Teardown     Stop Realm Application

*** Variables ***
${TARGET_UID}     010010694379

*** Test Cases ***
Verify User Connect To Device And Fetch Device Details Successfully
    [Documentation]    Logs in, scans available devices,connect to target device and validates all device details.
    [Tags]    regression

    Open Settings Screen
    Unlock Developer Options By Tapping Version    tap_count=10
    Navigate And Select Testing Endpoint
    Enter Credentials    ${User1-Details}[username]    ${User1-Details}[password]
    Submit Login Form
    Sleep                120s
    Give The Permission
    Validate scan screen parameter
    Sleep                60s

    ${TARGET_UID}    ${device_serial}    ${fw_version}=    Fetch Devices And Connect To Target
    Log              Connected to Model: ${device_serial} | Version: ${fw_version}
    Log To Console   Connected to Model: ${device_serial} | Version: ${fw_version}
    Validate Connection And Reading Modals    ${TARGET_UID}
    Wait Until Page Contains Element    ${UID_VALUE}    timeout=60s
    ${details_passed}    ${details_err}=    Run Keyword And Ignore Error
    ...    Scroll And Validate All Device Details    ${ALL_DEVICE_DETAILS_MAP}
    Wait Until Element Is Visible     ${BACK_ARROW_DEVICE_DETAILS_TAP}    timeout=15s
    Click Element                    ${BACK_ARROW_DEVICE_DETAILS_TAP}
    Validate scan screen parameter
    IF    '${details_passed}' == 'FAIL'
        Run Keyword And Continue On Failure    Fail    ${details_err}
    END
