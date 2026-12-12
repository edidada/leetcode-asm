; LeetCode 1169. Invalid Transactions
; char** invalidTransactions(char** transaction, int transactionSize, int* returnSize)
;
; 先把每笔交易拆成 name / time / amount / city，再两两比较：
; amount > 1000，或同名、相隔不超过 60 分钟且城市不同，都算无效。

extern malloc

section .bss
align 4
it_time: resd 1001
it_amt:  resd 1001
it_name: resb 16016
it_city: resb 16016

section .text
global invalidTransactions
invalidTransactions:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rsp + 16], rdx

    xor     ebp, ebp
.parse:
    cmp     ebp, r12d
    jge     .pd
    movsxd  rax, ebp
    mov     rsi, [rbx + rax*8]
    mov     rdi, rbp
    shl     rdi, 4
    lea     rdi, [rel it_name]
    add     rdi, rbp
    ; name 起点：it_name + i*16
    mov     rax, rbp
    shl     rax, 4
    lea     rdi, [rel it_name]
    add     rdi, rax

    ; 拷贝 name
.cname:
    movzx   eax, byte [rsi]
    cmp     al, ','
    je      .cnd
    cmp     al, 0
    je      .cnd
    mov     [rdi], al
    inc     rdi
    inc     rsi
    jmp     .cname
.cnd:
    mov     byte [rdi], 0
    cmp     byte [rsi], 0
    je      .pnext
    inc     rsi
    ; time
    xor     eax, eax
.ctime:
    movzx   ecx, byte [rsi]
    cmp     cl, ','
    je      .ctd
    cmp     cl, 0
    je      .ctd
    imul    eax, eax, 10
    sub     ecx, '0'
    add     eax, ecx
    inc     rsi
    jmp     .ctime
.ctd:
    movsxd  rdx, ebp
    lea     rcx, [rel it_time]
    mov     [rcx + rdx*4], eax
    cmp     byte [rsi], 0
    je      .pnext
    inc     rsi
    ; amount
    xor     eax, eax
.camt:
    movzx   ecx, byte [rsi]
    cmp     cl, ','
    je      .cad
    cmp     cl, 0
    je      .cad
    imul    eax, eax, 10
    sub     ecx, '0'
    add     eax, ecx
    inc     rsi
    jmp     .camt
.cad:
    movsxd  rdx, ebp
    lea     rcx, [rel it_amt]
    mov     [rcx + rdx*4], eax
    cmp     byte [rsi], 0
    je      .pnext
    inc     rsi
    ; city
    mov     rax, rbp
    shl     rax, 4
    lea     rdi, [rel it_city]
    add     rdi, rax
.ccity:
    movzx   eax, byte [rsi]
    cmp     al, 0
    je      .ccd
    mov     [rdi], al
    inc     rdi
    inc     rsi
    jmp     .ccity
.ccd:
    mov     byte [rdi], 0
.pnext:
    inc     ebp
    jmp     .parse
.pd:
    mov     edi, r12d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     r13, rax
    xor     r14d, r14d

    xor     ebp, ebp
.iloop:
    cmp     ebp, r12d
    jge     .idone
    movsxd  rax, ebp
    lea     rcx, [rel it_amt]
    cmp     dword [rcx + rax*4], 1000
    jg      .bad
    xor     r15d, r15d
.jloop:
    cmp     r15d, r12d
    jge     .jdone
    cmp     r15d, ebp
    je      .jn
    ; 同名？
    mov     rax, rbp
    shl     rax, 4
    lea     rdi, [rel it_name]
    add     rdi, rax
    movsxd  rax, r15d
    shl     rax, 4
    lea     rsi, [rel it_name]
    add     rsi, rax
.scmp:
    movzx   eax, byte [rdi]
    movzx   ecx, byte [rsi]
    cmp     al, cl
    jne     .jn
    test    al, al
    jz      .sames
    inc     rdi
    inc     rsi
    jmp     .scmp
.sames:
    ; 时间差
    movsxd  rax, ebp
    lea     rcx, [rel it_time]
    mov     eax, [rcx + rax*4]
    movsxd  rdx, r15d
    lea     rcx, [rel it_time]
    mov     edx, [rcx + rdx*4]
    sub     eax, edx
    mov     ecx, eax
    neg     ecx
    cmovs   ecx, eax
    cmp     ecx, 60
    jg      .jn
    ; 城市不同？
    mov     rax, rbp
    shl     rax, 4
    lea     rdi, [rel it_city]
    add     rdi, rax
    movsxd  rax, r15d
    shl     rax, 4
    lea     rsi, [rel it_city]
    add     rsi, rax
.ccmp:
    movzx   eax, byte [rdi]
    movzx   ecx, byte [rsi]
    cmp     al, cl
    jne     .bad
    test    al, al
    jz      .jn
    inc     rdi
    inc     rsi
    jmp     .ccmp
.jn:
    inc     r15d
    jmp     .jloop
.jdone:
    jmp     .inext
.bad:
    movsxd  rax, ebp
    mov     rdx, [rbx + rax*8]
    movsxd  rcx, r14d
    mov     [r13 + rcx*8], rdx
    inc     r14d
.inext:
    inc     ebp
    jmp     .iloop
.idone:
    mov     rdx, [rsp + 16]
    mov     [rdx], r14d
    mov     rax, r13
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits