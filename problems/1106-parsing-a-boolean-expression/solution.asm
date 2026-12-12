; LeetCode 1106. Parsing A Boolean Expression
; bool parseBoolExpr(char* expression)
;
; 递归下降：读到 t/f 直接返回；读到 ! & | 就跳过左括号，
; 逐个解析由逗号分隔的子表达式，按运算符求值，最后吃掉右括号。

section .bss
align 4
pb_i: resd 1

section .data
pb_s: dq 0

section .text
global parseBoolExpr
parseBoolExpr:
    push    rbx
    push    r12
    mov     [rel pb_s], rdi
    mov     dword [rel pb_i], 0
    call    pb_expr
    pop     r12
    pop     rbx
    ret

; int pb_expr(void)
pb_expr:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, [rel pb_s]
    movsxd  r12, dword [rel pb_i]
    movzx   eax, byte [rbx + r12]
    inc     r12d
    cmp     al, 't'
    jne     .f
    mov     eax, 1
    jmp     .store
.f:
    cmp     al, 'f'
    jne     .op
    xor     eax, eax
    jmp     .store
.op:
    movzx   r13d, al
    inc     r12d
    cmp     r13d, '!'
    je      .not
    cmp     r13d, '&'
    je      .and
    mov     r14d, 0
    jmp     .loop
.and:
    mov     r14d, 1
.loop:
    mov     [rel pb_i], r12d
    call    pb_expr
    mov     r12d, [rel pb_i]
    cmp     r13d, '&'
    jne     .orv
    and     r14d, eax
    jmp     .sep
.orv:
    or      r14d, eax
.sep:
    movzx   eax, byte [rbx + r12]
    inc     r12d
    cmp     al, ','
    je      .loop
    mov     eax, r14d
    jmp     .store
.not:
    mov     [rel pb_i], r12d
    call    pb_expr
    mov     r12d, [rel pb_i]
    movzx   ecx, byte [rbx + r12]
    inc     r12d
    xor     eax, 1
.store:
    mov     [rel pb_i], r12d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits