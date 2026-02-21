
*** Settings ***
Resource    ../resources/variables.robot
Resource    ../resources/keywords.robot

*** Test Cases ***
RAG Health Is OK
    Create Session    rag    ${RAG_API_BASE}
    ${resp}=    Get Request    rag    /health
    Should Be Equal As Integers    ${resp.status_code}    200
    Should Contain    ${resp.text}    ok

RAG Search Basic
    RAG Search Should Work    ${RAG_API_BASE}    hello
