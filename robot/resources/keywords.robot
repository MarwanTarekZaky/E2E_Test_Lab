
*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary

*** Keywords ***
GET Should Return 200 And JSON
    [Arguments]    ${url}
    Create Session    api    ${url}
    ${resp}=    Get Request    api    /
    Should Be Equal As Integers    ${resp.status_code}    200
    ${content_type}=    Get From Dictionary    ${resp.headers}    content-type
    Should Contain    ${content_type.lower()}    json

RAG Search Should Work
    [Arguments]    ${base}    ${q}
    Create Session    rag    ${base}
    ${resp}=    Get Request    rag    /api/search    params=${{"q": ${q}}}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${body}=    To JSON    ${resp.text}
    Dictionary Should Contain Key    ${body}    results

Telemetry History Should Work
    [Arguments]    ${base}
    Create Session    tel    ${base}
    ${resp}=    Get Request    tel    /api/telemetry/history
    Should Be Equal As Integers    ${resp.status_code}    200
    ${body}=    Evaluate    __import__('json').loads(${resp.text})
    # Should be list or empty
    Run Keyword If    '${body.__class__.__name__}' != 'list'    Fail    Response body is not a list
