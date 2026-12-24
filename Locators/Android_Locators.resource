*** Settings ***
Library           AppiumLibrary

*** Variables ***

#*** Test Variable ***
&{User1-Details}        username=globalstarapps       password=SpotTest26!

# Login Page Elements
${USERNAME_FIELD}            xpath=(//android.widget.EditText)[1]
${PASSWORD_FIELD}            xpath=(//android.widget.EditText)[2]
${LOGIN_BUTTON}              xpath=//android.widget.Button[ancestor::android.view.View[./android.widget.TextView[@text='LOGIN']]]
# Settings Page Elements
#${SETTINGS_BUTTON}           xpath=//android.widget.ImageView[@bounds='[28,201][154,327]']
${SETTINGS_BUTTON}           xpath=//android.widget.ImageView[@content-desc="settings"]
#${VERSION_ELEMENT}           xpath=//android.view.View[@bounds='[0,341][1080,2240]']/android.view.View[@index='3']
#${VERSION_ELEMENT}           xpath=/android.widget.TextView[@text="2.7.2 (1008)"]
${VERSION_ELEMENT}           xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[1]/android.view.View[2]
${SUPPORT_API_ENDPOINT}      xpath=//android.view.View[@clickable='true'][.//android.widget.TextView[@text='Support API Endpoint']]
${TESTING_ENDPOINT}          xpath=//android.view.View[@clickable='true'][.//android.widget.TextView[@text='Testing']]
#Configuration Page Elements
${ConfigUpdate_Button}       xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[1]/android.view.View[2]
${Configuration_Button}      xpath=//android.widget.TextView[@text="Configuration"]
${Intergrity200_Button}      xpath=//android.widget.TextView[@text="INTEGRITY 200"]
${Config_Profile_Name}       Adv_Per_TRACK
${Alow_Permission}           xpath=//android.widget.Button[@resource-id="com.android.permissioncontroller:id/permission_allow_button"]
${Config_Profile_Name}       Std_USB_D_12_A_34
${Alow_Permission1}           xpath=//android.widget.Button[@resource-id="com.android.permissioncontroller:id/permission_allow_button"]
${Alow_Permission}           xpath=//android.widget.Button[contains(@text, 'Allow') or contains(@text, 'while using the app')]
${TITLE_LOCATOR}             xpath=//android.view.View[./android.widget.TextView[@text='Scan']]
#config button
${CONFIG_UPDATE_BUTTON}      xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[1]/android.view.View[2]


# Highly specific button locators based on the screen layout
${BTN_FILTER}                xpath=//android.view.View[@clickable='true' and .//android.widget.TextView[@text='Filter']]
${BTN_CONFIG_UPDATE}         xpath=//android.view.View[@clickable='true' and .//android.widget.TextView[@text='Config/Update']]
${BTN_POWER_OFF}             xpath=//android.view.View[@clickable='true' and .//android.widget.TextView[@text='Power Off']]

# configuration field from the list
${ITEM_CONFIGURATION}        xpath=//android.view.View[./android.widget.TextView[@text='CONFIG/UPDATE']]/android.widget.TextView[@text='Configuration']
# Update field from the list
${ITEM_UPDATE}               xpath=//android.view.View[./android.widget.TextView[@text='CONFIG/UPDATE']]/android.widget.TextView[@text='Update']

# Locator for the update list Int200
${ITEM_INT200}               xpath=//android.view.View[./android.widget.TextView[@text='UPDATE']]/android.widget.TextView[@text='INTEGRITY 200']

${RADIO_DEVICE_GST}          xpath=//android.view.View[.//android.widget.TextView[@text='gst-010010696390']]/android.view.View[@content-desc='selector_indicator']
#${RADIO_DEVICE_GST}      xpath=//android.view.View[.//android.widget.TextView[@text='gst-010010695392']]/android.view.View[@content-desc='selector_indicator']
${TXT_SELECTION_COUNT}       xpath=//android.widget.TextView[contains(@text, 'devices selected')]
${BTN_REVIEW_DEVICES}        xpath=//android.view.View[@clickable='true' and .//android.widget.TextView[@text='REVIEW DEVICES TO UPDATE']]
${BTN_UPDATE}                xpath=//android.view.View[@clickable="true"]//android.widget.TextView[@text="UPDATE"]
${BTN_CONTINUE_UPDATE}       xpath=//android.view.ViewGroup//android.view.View[@index="2"]/android.widget.TextView
${PAGE_TITLE}                xpath=//android.view.View/android.view.View/android.widget.TextView[@index="0" and parent::android.view.View]
${PROGRESS_BAR}              xpath=//android.widget.ProgressBar or //android.widget.TextView[contains(@text, "Updating application")]
${UPDATE_HEADER_XPATH}       xpath=//android.widget.TextView[@text="Completed"]
${ACKNOWLEDGE_BTN}           xpath=//android.widget.TextView[@text="ACKNOWLEDGE"]/following-sibling::android.widget.Button
#${DEVICE_ID}      //android.widget.TextView[contains(@text, 'gst-010005949515')]
${STATUS_XPATH}    //android.widget.TextView[@text='No update needed']
#${STATUS_XPATH}              xpath=//android.widget.TextView[contains(@text='No update needed')]

${Acknowledge_Button}         //android.widget.TextView[@text="ACKNOWLEDGE"]/following-sibling::android.widget.Button

#${VERSION_XPATH}   //android.view.View[@clickable="true"])[1]//android.widget.TextView[@text="v 0.2.0"]
${VERSION_XPATH}    //android.widget.TextView[@text="gst-010010696390"]/following-sibling::android.widget.TextView[1]

${EXPECTED_VERSION}   v 0.2.0

#${UPDATE_HEADER_XPATH}    //android.widget.TextView[@text="Update complete"]
#${ACKNOWLEDGE_BTN}       //android.widget.TextView[@text="ACKNOWLEDGE"]/parent::android.view.View
# Add a failure locator based on your UI's error screen layout if applicable
${FAILURE_HEADER_XPATH}   //android.widget.TextView[@text="gst-010010696390"]/following-sibling::android.widget.TextView[@text="Failed"]
#${LATEST_FW_VERSION}      //android.widget.TextView[@text="The following devices will be updated to the latest firmware version 0.2.0:"]
${LATEST_FW_VERSION}      //android.widget.TextView[@text="Updating devices to firmware version 0.2.2 …"]
${SCAN_XPATH}                xpath=//android.widget.TextView[@text="Scan"]
${SCAN_FILTER}               xpath=//android.widget.TextView[contains(@text, "Filter")]
${SCAN_CONFIG_UPDATE}        xpath=//android.widget.TextView[contains(@text, "Config/Update")]
${SCAN_POWER_OFF}            xpath=//android.widget.TextView[contains(@text, "Power Off")]
${CONFIG_UPDATE_POPUP}       xpath=//android.widget.TextView[@text="CONFIG/UPDATE"]
${CONFIG/UPDATE_HEADER}      xpath=//android.widget.TextView[@text="CONFIG/UPDATE"]
${CONFIG_UPDATE_DESC}        xpath=//android.widget.TextView[@text="Select multi-device update option."]
${CONFIGURATION_TAB}         xpath=//android.widget.TextView[@text="Configuration"]
${UPDATE_TAB}                xpath=//android.widget.TextView[@text="Update"]
${CANCEL_BTN}                xpath=//*[contains(@text, "CANCEL")]
${CANCEL_BTN_TAP}            xpath=//android.widget.Buttons
#${DEVICE_ID_SCANSCREEN}      xpath=//qp1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[2]/android.view.View -- 2.7.4
${DEVICE_ID_SCANSCREEN}      xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[2]/android.view.View[2]
#{CONNECT_BTN}               xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[2]/android.view.View[1]/android.view.View[3]/android.view.View/android.widget.Button
${CONNECT_BTN}               xpath=//*[contains(@text, '010010694379')]/following::*[contains(@text, 'CONNECT') or contains(@content-desc, 'CONNECT')][1]

#Xpath locators for device details screen
${DEVICE_HEADER}             xpath=//android.widget.TextView[starts-with(@text, "gst-")]
#${UID_VALUE}                xpath=//android.widget.TextView[@text="UID"]/following-sibling::android.widget.TextView[1]
${UID_VALUE}                 xpath=//android.widget.TextView[@text="UID"]/following::android.widget.TextView[1]

${MFG_DATE_VALUE}            xpath=//android.widget.TextView[@text="MANUFACTURING DATE"]/following-sibling::android.widget.TextView[1]
${HW_VER_VALUE}              xpath=//android.widget.TextView[@text="HW VERSION"]/following-sibling::android.widget.TextView[1]
${VALID_TO_VALUE}            xpath=//android.widget.TextView[@text="VALID TO"]/following-sibling::android.widget.TextView[1]
${ACT_STATE_VALUE}           xpath=//android.widget.TextView[@text="ACTIVATION STATE"]/following-sibling::android.widget.TextView[1]
${IMEI_NUMBER_DETAILS}       xpath=//android.widget.TextView[@text="IMEI"]/following::android.widget.TextView[string-length(@text)=15]


#Xpath locators for device details screen after scrolling
${FW_VERSION_LBL}            xpath=//android.widget.TextView[@text="FW VERSION"]
${RECEIVER_SECTION_HDR}      xpath=//android.widget.TextView[@text="RECEIVER"]
${SIGNAL_QUALITY_LBL}        xpath=//android.widget.TextView[@text="SIGNAL QUALITY"]
${CONFIG_SECTION_HDR}        xpath=//android.widget.TextView[@text="CONFIGURATION"]
${CONFIG_PROFILE_LBL}        xpath=//android.widget.TextView[@text="CONFIGURATION PROFILE"]
${CONFIG_TYPE_LBL}           xpath=//android.widget.TextView[@text="CONFIGURATION TYPE"]
#get dynamic values for device details screen
${CONFIG_PROFILE_VALUE}      xpath=//android.widget.TextView[@text="CONFIGURATION PROFILE"]/following::android.widget.TextView
${CONFIG_TYPE_VALUE}         xpath=//android.widget.TextView[@text="CONFIGURATION TYPE"]/following-sibling::android.widget.TextView[1]
#${FW_VERSION_VALUE}          xpath=//android.widget.TextView[@text="FW VERSION"]/following::android.widget.TextView[contains(@text, '.')]
${FW_VERSION_VALUE}          xpath=//android.widget.TextView[@text="FW VERSION"]/following::android.widget.TextView[1]

${GPS_CHECK_LBL}             xpath=//android.widget.TextView[@text="GPS CHECK"]
${GPS_FIX_FAILURES_LBL}      xpath=//android.widget.TextView[@text="GPS FIX FAILURES"]
${MODEM_CHECK_LBL}           xpath=//android.widget.TextView[@text="MODEM CHECK"]
${TX_POWER_LBL}              xpath=//android.widget.TextView[@text="TRANSMITTER POWER"]
${TX_RADIO_ASTRO_LBL}        xpath=//android.widget.TextView[@text="TRANSMITTER RADIO ASTRONOMY"]
${TX_TEMP_LBL}               xpath=//android.widget.TextView[@text="TRANSMITTER TEMPERATURE"]
${GPS_MEAN_FIX_TIME_LBL}     xpath=//android.widget.TextView[@text="GPS MEAN FIX TIME"]
${GPS_MEAN_FIX_TIME_VALUE}   xpath=//android.widget.TextView[@text="GPS MEAN FIX TIME"]/following::android.widget.TextView
${HEALTH_MSG_FREQ_HDR}       xpath=//android.widget.TextView[@text="HEALTH CHECK MESSAGE FREQUENCY"]
${LAST_HEALTH_MSG_LBL}       xpath=//android.widget.TextView[@text="LAST HEALTH CHECK MESSAGE"]

#message counters
${NEXT_HEALTH_CHECK_MESSAGE}          xpath=//android.widget.TextView[@text="NEXT HEALTH CHECK MESSAGE"]
${MSGS_CURRENT_QUEUE}                 xpath=//android.widget.TextView[@text="MESSAGES CURRENTLY IN QUEUE"]
${MSGS_SENT_LAST_HLTH_CHK}            xpath=//android.widget.TextView[@text="MESSAGES SENT SINCE LAST HEALTH CHECK"]
${MSGS_PREEMPTED_LAST_HLTH_CHK}       xpath=//android.widget.TextView[@text="MESSAGES PREEMPTED SINCE LAST HEALTH CHECK"]
${BACK_ARROW_DEVICE_DETAILS_TAP}      xpath=//op1/android.view.View/android.view.View/android.view.View[1]/android.view.View/android.view.View[2]/android.view.View/android.view.View[1]/android.widget.Button
#locators for validating connecting modal
${CONNECTING_MODAL_TXT}               xpath=//android.widget.TextView[@text="CONNECTING"]
${CONNECTING_CANCEL_BTN}              xpath=//android.widget.Button[@text="CANCEL"] | //android.widget.TextView[@text="CANCEL"]
${READING_DETAILS_MODAL_TXT}          xpath=//android.widget.TextView[@text="READING DEVICE DETAILS"]
${MODAL_PROGRESS_BAR}                 xpath=//android.widget.ProgressBar
${DETAILS_TAB}                        xpath=//android.view.View[@content-desc="Details"]

#Fastsearch related 

#Scan screen related variables.
#${TARGET_DEVICE_ID}    gst-010010695392
${TARGET_DEVICE_ID}    gst-010010696390
${DEVICE_ROW_LOCATOR}  xpath=//android.widget.TextView[@text='${TARGET_DEVICE_ID}']/ancestor::android.view.View[@clickable='true']
${CONNECT_BTN_LOCATOR}    xpath=//android.widget.TextView[@text='${TARGET_DEVICE_ID}']/ancestor::android.view.View[@clickable='true'][1]//android.widget.TextView[@text='CONNECT']/parent::android.view.View[@clickable='true']
#${HEADER_DEVICE_ID}    gst-010010695392
#${FORMATTED_UID}       010-010-695-392
${HEADER_DEVICE_ID}    gst-010010696390
${FORMATTED_UID}       010-010-696-390

${HEADER_ID_LOCATOR}   xpath=//android.widget.TextView[@text='${HEADER_DEVICE_ID}']
${UID_VALUE_LOCATOR}   xpath=//android.widget.TextView[@text='UID']/following-sibling::android.widget.TextView[1]

${ACTIVATION_STATE_LOCATOR}    xpath=//android.widget.TextView[@text='ACTIVATION STATE']/following-sibling::android.widget.TextView[1]
${FAST_SEARCH_BTN_LOCATOR}     xpath=//android.widget.TextView[@text='START FAST SEARCH']/parent::android.view.View[@clickable='true']
${FAST_SEARCH_SUCCESS_MSG}       xpath=//android.widget.TextView[contains(@text, 'Fast Search started successfully')]
${CLOSE_DIALOG_BTN_LOCATOR}      xpath=//android.widget.TextView[@text='CLOSE']/parent::android.view.View[@clickable='true']
${EXPECTED_FAST_SEARCH_MSG}      Fast Search started successfully. Please allow a few minutes for the process to complete. If unsuccessful, check signal quality and reposition device if necessary. Fast Search may be started again after 5 minutes.
${FAST_SEARCH_ERROR_TEXT}        Unable to start Fast Search. Please try again.
${FAST_SEARCH_ERROR_MSG}         xpath=//android.widget.TextView[@text='${FAST_SEARCH_ERROR_TEXT}']
#${CLOSE_DIALOG_BTN_LOCATOR}      xpath=//android.widget.TextView[@text='CLOSE']/parent::android.view.View[@clickable='true']
${BACK_BTN_LOCATOR}              xpath=//android.view.View[@content-desc='back']/parent::android.view.View[@clickable='true']