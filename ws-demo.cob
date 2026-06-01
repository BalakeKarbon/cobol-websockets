       IDENTIFICATION DIVISION.
       PROGRAM-ID. WSDEMO.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-WS-VAR PIC X(10) VALUE 'mySocket'.
       01 WS-URL    PIC X(25) VALUE 'ws://localhost:8080'.
       01 WS-OPEN   PIC X(8) VALUE 'ONOPENWS'.
       01 WS-MSG    PIC X(9) VALUE 'ONMSGWS'.
       01 WS-ERR    PIC X(8) VALUE 'ONERRWS'.
       01 WS-RET    PIC S9.
       01 WS-BUF    PIC X(1024).
       LINKAGE SECTION.
       01 LS-MSG    PIC X(1024).
       PROCEDURE DIVISION.
       MAIN-PARA.
           CALL 'cobdom_create_element' USING 'chatInput', 'input'
             RETURNING WS-RET.
           CALL 'cobdom_create_element' USING 'sendBtn', 'button'
             RETURNING WS-RET.
           CALL 'cobdom_inner_html' USING 'sendBtn', 'Send'
             RETURNING WS-RET.
           CALL 'cobdom_create_element' USING 'chatDiv', 'div'
             RETURNING WS-RET.
           CALL 'cobdom_append_child' USING 'chatInput', 'body'
             RETURNING WS-RET.
           CALL 'cobdom_append_child' USING 'sendBtn', 'body'
             RETURNING WS-RET.
           CALL 'cobdom_append_child' USING 'chatDiv', 'body'
             RETURNING WS-RET.
           CALL 'cobdom_add_event_listener' USING 'sendBtn', 'click',
             'SENDMSG' RETURNING WS-RET.
           CALL 'cobdom_websocket_connect' USING WS-WS-VAR, WS-URL,
             WS-OPEN, WS-MSG, WS-ERR RETURNING WS-RET.
           GOBACK.
       SENDMSG-PARA.
           CALL 'cobdom_get_value' USING WS-BUF, 'chatInput'
             RETURNING WS-RET.
           CALL 'cobdom_websocket_send' USING WS-WS-VAR, WS-BUF
             RETURNING WS-RET.
           GOBACK.
       ONOPEN-PARA.
           CALL 'cobdom_inner_html' USING 'chatDiv', 'Connected!'
             RETURNING WS-RET.
           GOBACK.
       ONMSG-PARA.
           CALL 'cobdom_append_html' USING 'chatDiv', LS-MSG
             RETURNING WS-RET.
           GOBACK.
       ONERR-PARA.
           CALL 'cobdom_inner_html' USING 'chatDiv', 'Error!'
             RETURNING WS-RET.
           GOBACK.
       ENTRY 'MAIN'.
           PERFORM MAIN-PARA.
       ENTRY 'SENDMSG'.
           PERFORM SENDMSG-PARA.
       ENTRY 'ONOPENWS'.
           PERFORM ONOPEN-PARA.
       ENTRY 'ONMSGWS' USING LS-MSG.
           PERFORM ONMSG-PARA.
       ENTRY 'ONERRWS'.
           PERFORM ONERR-PARA.
