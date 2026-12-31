*** Settings ***
Library           AppiumLibrary

*** Variables ***
${REMOTE_URL}     http://127.0.0.1:4723
${PLATFORM}       Android
#${DEVICE_NAME}    4B181VDAQ0001S
#${DEVICE_NAME}     RZCX927AG1F
${DEVICE_NAME}     804KPQJ1799828
${APP_PACKAGE}    com.globalstar.realm
${APP_ACTIVITY}   com.globalstar.iot.system.MainActivity

*** Keywords ***
Start Realm Application
    Open Application    ${REMOTE_URL}
    ...                 platformName=${PLATFORM}
    ...                 appium:deviceName=${DEVICE_NAME}
    ...                 appium:appPackage=${APP_PACKAGE}
    ...                 appium:appActivity=${APP_ACTIVITY}
    ...                 appium:appWaitActivity=*
    ...                 appium:automationName=UiAutomator2
    ...                 appium:noReset=${True}
#    ...                 appium:forceAppLaunch=${True}
    ...                 appium:newCommandTimeout=800

Stop Realm Application
    Close Application
