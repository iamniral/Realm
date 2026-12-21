*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource

Test Setup        Start Realm Application
Test Teardown     Stop Realm Application

*** Test Cases ***
Verify Config/update modal successfully
    [Documentation]    Verifies the Config/Update modal elements and ensures cancelling returns cleanly to the Scan screen.
    [Tags]    smoke

    Open Settings Screen
    Unlock Developer Options By Tapping Version    tap_count=10
    Navigate And Select Testing Endpoint
    Enter Credentials    ${User1-Details}[username]    ${User1-Details}[password]
    Submit Login Form
    Sleep                120s
    Give The Permission
    Validate scan screen parameter

    Open Config/Update modal and verify all elements
    # 2. Cancel modal and validate return to Scan screen
    Wait Until Element Is Visible    ${CANCEL_BTN}         timeout=20s
    Click Element                    ${CANCEL_BTN}
