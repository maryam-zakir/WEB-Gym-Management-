INCLUDE Irvine32.inc

.data
; ----- PIN -----
pin         DWORD 1234
user_pin    DWORD ?

; ----- Balance -----
balance     DWORD 1000
amount      DWORD ?
choice      DWORD ?

; ----- Messages -----
msg_welcome BYTE 13,10,"===== SIMPLE ATM SIMULATOR =====",0
msg_pin     BYTE "Enter PIN: ",0
msg_wrong   BYTE 13,10,"Incorrect PIN! Access Denied.",0
msg_correct BYTE 13,10,"PIN Verified Successfully.",0

menuMsg         BYTE 13,10,"----- ATM MENU -----",0
option1         BYTE "1. Balance Inquiry",13,10,0
option2         BYTE "2. Deposit",13,10,0
option3         BYTE "3. Withdraw",13,10,0
option4         BYTE "4. Exit",13,10,0
promptChoice    BYTE "Enter your choice (1-4): ",0

balanceMsg      BYTE 13,10,"Current Balance: ",0
depositMsg      BYTE 13,10,"Enter Deposit Amount: ",0
withdrawMsg     BYTE 13,10,"Enter Withdrawal Amount: ",0
insufficientMsg BYTE 13,10,"Insufficient Balance!",0
successMsg      BYTE 13,10,"Transaction successful!",0
pressAnyKeyMsg  BYTE 13,10,"Press any key to return to menu...",0

; ----- Receipts -----
rec_head  BYTE 13,10,"----- ATM RECEIPT -----",0
rec_tran  BYTE "Transaction: ",0
rec_amt   BYTE 13,10,"Amount: ",0
rec_bal   BYTE 13,10,"Current Balance: ",0
rec_foot  BYTE 13,10,"----------------------",0

tran_balance  BYTE "Balance Inquiry",0
tran_deposit  BYTE "Deposit",0
tran_withdraw BYTE "Withdraw",0

.code
; ================= MAIN =================
main PROC
    call Clrscr

    ; Welcome message
    mov edx, OFFSET msg_welcome
    call WriteString

    ; Ask PIN
ask_pin:
    mov edx, OFFSET msg_pin
    call WriteString
    call ReadInt
    mov user_pin, eax

    mov eax, user_pin
    cmp eax, pin
    jne wrong_pin   ; jump if PIN incorrect

    ; Show success message and pause
    mov edx, OFFSET msg_correct
    call WriteString
    call Crlf
    call ReadChar           ; wait for key press

    call MainMenu
    exit
main ENDP

; ================= WRONG PIN =================
wrong_pin PROC
    mov edx, OFFSET msg_wrong
    call WriteString
    call Crlf
    call ReadChar           ; pause so user can see message
    exit                     ; terminate program
wrong_pin ENDP

; ================= MAIN MENU =================
MainMenu PROC
MenuLoop:
    call Clrscr

    ; Print menu
    mov edx, OFFSET menuMsg
    call WriteString
    mov edx, OFFSET option1
    call WriteString
    mov edx, OFFSET option2
    call WriteString
    mov edx, OFFSET option3
    call WriteString
    mov edx, OFFSET option4
    call WriteString

    mov edx, OFFSET promptChoice
    call WriteString
    call ReadInt
    mov choice, eax

    cmp eax, 1
    je CheckBalance
    cmp eax, 2
    je Deposit
    cmp eax, 3
    je Withdraw
    cmp eax, 4
    je ExitProgram
    jmp MenuLoop

; -------------------------------
CheckBalance:
    mov edx, OFFSET balanceMsg
    call WriteString
    mov eax, balance
    call WriteInt
    call Crlf
    call PrintReceiptBalance
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    jmp MenuLoop

; -------------------------------
Deposit:
    mov edx, OFFSET depositMsg
    call WriteString
    call ReadInt
    mov amount, eax
    add balance, eax
    call PrintReceiptDeposit
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    jmp MenuLoop

; -------------------------------
Withdraw:
    mov edx, OFFSET withdrawMsg
    call WriteString
    call ReadInt
    mov amount, eax
    cmp balance, eax
    jb Insufficient
    sub balance, eax
    call PrintReceiptWithdraw
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    jmp MenuLoop

Insufficient:
    mov edx, OFFSET insufficientMsg
    call WriteString
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    jmp MenuLoop

; -------------------------------
ExitProgram:
    ret

; ================= RECEIPTS =================
PrintReceiptBalance PROC
    mov edx, OFFSET rec_head
    call WriteString
    mov edx, OFFSET rec_tran
    call WriteString
    mov edx, OFFSET tran_balance
    call WriteString
    mov edx, OFFSET rec_bal
    call WriteString
    mov eax, balance
    call WriteInt
    mov edx, OFFSET rec_foot
    call WriteString
    ret
PrintReceiptBalance ENDP

PrintReceiptDeposit PROC
    mov edx, OFFSET rec_head
    call WriteString
    mov edx, OFFSET rec_tran
    call WriteString
    mov edx, OFFSET tran_deposit
    call WriteString
    mov edx, OFFSET rec_amt
    call WriteString
    mov eax, amount
    call WriteInt
    mov edx, OFFSET rec_bal
    call WriteString
    mov eax, balance
    call WriteInt
    mov edx, OFFSET rec_foot
    call WriteString
    ret
PrintReceiptDeposit ENDP

PrintReceiptWithdraw PROC
    mov edx, OFFSET rec_head
    call WriteString
    mov edx, OFFSET rec_tran
    call WriteString
    mov edx, OFFSET tran_withdraw
    call WriteString
    mov edx, OFFSET rec_amt
    call WriteString
    mov eax, amount
    call WriteInt
    mov edx, OFFSET rec_bal
    call WriteString
    mov eax, balance
    call WriteInt
    mov edx, OFFSET rec_foot
    call WriteString
    ret
PrintReceiptWithdraw ENDP

MainMenu ENDP
END main
