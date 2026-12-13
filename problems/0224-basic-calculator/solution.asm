; LeetCode 224. Basic Calculator
; int calculate(char *s)
;
; 递归下降：expr := term (('+'|'-') term)*, term := number | '(' expr ')' | '-' term
; 扫描位置存于静态变量 cur224。

default rel

section .bss
cur224: resq 1

section .text

global calculate
calculate:
    push    rbx
    mov     [cur224], rdi
    call    .expr
    pop     rbx
    ret

.expr:
    push    rbp
    push    r12
    call    .term
    mov     ebp, eax
.loop:
    mov     rsi, [cur224]
.esp:
    cmp     byte [rsi], 32
    jne     .espd
    inc     rsi
    jmp     .esp
.espd:
    movzx   r12d, byte [rsi]
    cmp     r12d, 43
    je      .add
    cmp     r12d, 45
    je      .sub
    jmp     .done
.add:
    inc     rsi
    mov     [cur224], rsi
    call    .term
    add     ebp, eax
    jmp     .loop
.sub:
    inc     rsi
    mov     [cur224], rsi
    call    .term
    sub     ebp, eax
    jmp     .loop
.done:
    mov     eax, ebp
    pop     r12
    pop     rbp
    ret

.term:
    push    rbp
    push    r12
    mov     rsi, [cur224]
.tsp:
    cmp     byte [rsi], 32
    jne     .tspd
    inc     rsi
    jmp     .tsp
.tspd:
    movzx   eax, byte [rsi]
    cmp     eax, 40
    je      .paren
    cmp     eax, 45
    je      .neg
    xor     ebp, ebp
.tnum:
    movzx   eax, byte [rsi]
    sub     eax, 48
    cmp     eax, 9
    ja      .tnumd
    imul    ebp, ebp, 10
    add     ebp, eax
    inc     rsi
    jmp     .tnum
.tnumd:
    mov     [cur224], rsi
    mov     eax, ebp
    pop     r12
    pop     rbp
    ret
.paren:
    inc     rsi
    mov     [cur224], rsi
    call    .expr
    mov     ebp, eax
    mov     rsi, [cur224]
.p2:
    cmp     byte [rsi], 32
    jne     .p2d
    inc     rsi
    jmp     .p2
.p2d:
    cmp     byte [rsi], 41
    jne     .p3
    inc     rsi
.p3:
    mov     [cur224], rsi
    mov     eax, ebp
    pop     r12
    pop     rbp
    ret
.neg:
    inc     rsi
    mov     [cur224], rsi
    call    .term
    neg     eax
    pop     r12
    pop     rbp
    ret
