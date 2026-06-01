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
       01 WS-CHAT   PIC X(10) VALUE 'chatDiv'.
       01 WS-INPUT  PIC X(9) VALUE 'chatInput'.
       01 WS-SEND   PIC X(7) VALUE 'sendBtn'.
       01 WS-BODY   PIC X(4) VALUE 'body'.
       01 WS-CON    PIC X(10) VALUE 'Connected!'.
       01 WS-ERRMSG PIC X(6) VALUE 'Error!'.
       01 WS-BINMSG PIC X(20) VALUE 'Binary data received'.
       LINKAGE SECTION.
       01 LS-MSG    PIC X(1024).
       01 LS-SIZE   PIC 9(10).
       01 LS-PTR    POINTER.
       PROCEDURE DIVISION.
       MAIN-PARA.
           CALL 'cobdom_create_element' USING WS-INPUT, 'input'
             RETURNING WS-RET.
           CALL 'cobdom_create_element' USING WS-SEND, 'button'
             RETURNING WS-RET.
           CALL 'cobdom_inner_html' USING WS-SEND, 'Send'
             RETURNING WS-RET.
           CALL 'cobdom_create_element' USING WS-CHAT, 'div'
             RETURNING WS-RET.
           CALL 'cobdom_append_child' USING WS-INPUT, WS-BODY
             RETURNING WS-RET.
           CALL 'cobdom_append_child' USING WS-SEND, WS-BODY
             RETURNING WS-RET.
           CALL 'cobdom_append_child' USING WS-CHAT, WS-BODY
             RETURNING WS-RET.
           CALL 'cobdom_add_event_listener' USING WS-SEND, 'click',
             'SENDMSG' RETURNING WS-RET.
           CALL 'cobdom_websocket_connect' USING WS-WS-VAR, WS-URL,
             WS-OPEN, WS-MSG, WS-ERR RETURNING WS-RET.
           GOBACK.
       SENDMSG-PARA.
           CALL 'cobdom_get_value' USING WS-BUF, WS-INPUT
             RETURNING WS-RET.
           CALL 'cobdom_websocket_send' USING WS-WS-VAR, WS-BUF
             RETURNING WS-RET.
           GOBACK.
       ONOPEN-PARA.
           CALL 'cobdom_inner_html' USING WS-CHAT, WS-CON
             RETURNING WS-RET.
           GOBACK.
       ONMSG-PARA.
           CALL 'cobdom_append_html' USING WS-CHAT, WS-BINMSG
             RETURNING WS-RET.
           GOBACK.
       ONMSG-TEXT-PARA.
           CALL 'cobdom_append_html' USING WS-CHAT, LS-MSG
             RETURNING WS-RET.
           GOBACK.
       ONERR-PARA.
           CALL 'cobdom_inner_html' USING WS-CHAT, WS-ERRMSG
             RETURNING WS-RET.
           GOBACK.
       ENTRY 'MAIN'.
           PERFORM MAIN-PARA.
       ENTRY 'SENDMSG'.
           PERFORM SENDMSG-PARA.
       ENTRY 'ONOPENWS'.
           PERFORM ONOPEN-PARA.
       ENTRY 'ONMSGWS' USING LS-MSG.
           PERFORM ONMSG-TEXT-PARA.
       ENTRY 'ONMSGWS-BIN' USING BY VALUE LS-SIZE, BY VALUE LS-PTR.
           PERFORM ONMSG-PARA.
       ENTRY 'ONERRWS'.
           PERFORM ONERR-PARA.
