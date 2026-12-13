; 0640 求解方程
; char *solveEquation(char *equation)
default rel
global solveEquation
extern malloc
extern sprintf

section .rodata
fmt_eq: db "x=%d", 0
msg_inf: db "Infinite solutions", 0
msg_no: db "No solution", 0

section .text
solveEquation:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r14, rdi
    xor r12, r12
    xor r13, r13
    mov r15d, 1
.loop:
    movzx eax, byte [r14]
    test al, al
    jz .solve
    cmp al, '='
    jne .term
    mov r15d, -1
    inc r14
    jmp .loop
.term:
    mov ebx, 1
    cmp al, '+'
    jne .chkminus
    inc r14
    jmp .num
.chkminus:
    cmp al, '-'
    jne .num
    mov ebx, -1
    inc r14
.num:
    xor ebp, ebp
    xor r8d, r8d
.dig:
    movzx eax, byte [r14]
    sub eax, '0'
    cmp eax, 9
    ja .dige
    imul ebp, ebp, 10
    add ebp, eax
    inc r14
    mov r8d, 1
    jmp .dig
.dige:
    test r8d, r8d
    jnz .have
    mov ebp, 1
.have:
    imul ebp, ebx
    imul ebp, r15d
    cmp byte [r14], 'x'
    jne .const
    movsxd rax, ebp
    add r12, rax
    inc r14
    jmp .loop
.const:
    movsxd rax, ebp
    add r13, rax
    jmp .loop
.solve:
    test r12, r12
    jnz .one
    test r13, r13
    jnz .nosol
    lea rax, [msg_inf]
    jmp .ret
.nosol:
    lea rax, [msg_no]
    jmp .ret
.one:
    mov edi, 32
    call malloc wrt ..plt
    mov rbx, rax
    mov rax, r13
    neg rax
    cqo
    idiv r12
    mov rdi, rbx
    lea rsi, [fmt_eq]
    mov rdx, rax
    xor eax, eax
    call sprintf wrt ..plt
    mov rax, rbx
.ret:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits