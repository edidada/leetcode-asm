; 0592 分数加减运算
; char *fractionAddition(char *expression)
default rel
global fractionAddition
extern malloc
extern sprintf

section .rodata
fmt_nd: db "%ld/%ld", 0
fmt_n:  db "%ld", 0

section .text
fractionAddition:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r14, rdi
    xor r12, r12
    mov r13, 1
.loop:
    movzx eax, byte [r14]
    test al, al
    jz .done
    mov r15d, 1
    cmp al, '-'
    jne .plus
    mov r15d, -1
    inc r14
    jmp .num
.plus:
    cmp al, '+'
    jne .num
    inc r14
.num:
    xor ebx, ebx
.n1:
    movzx eax, byte [r14]
    sub eax, '0'
    cmp eax, 9
    ja .n1e
    imul ebx, ebx, 10
    add ebx, eax
    inc r14
    jmp .n1
.n1e:
    inc r14
    xor ebp, ebp
.d1:
    movzx eax, byte [r14]
    sub eax, '0'
    cmp eax, 9
    ja .d1e
    imul ebp, ebp, 10
    add ebp, eax
    inc r14
    jmp .d1
.d1e:
    mov rax, r12
    imul rax, rbp
    movsxd rcx, r15d
    imul rcx, rbx
    imul rcx, r13
    add rax, rcx
    mov r12, rax
    mov rax, r13
    imul rax, rbp
    mov r13, rax
    mov rdi, r12
    mov rsi, r13
    call gcd592
    mov rcx, rax
    mov rax, r12
    cqo
    idiv rcx
    mov r12, rax
    mov rax, r13
    cqo
    idiv rcx
    mov r13, rax
    jmp .loop
.done:
    test r13, r13
    jns .pos
    neg r13
    neg r12
.pos:
    mov edi, 32
    call malloc wrt ..plt
    mov rbx, rax
    mov rdi, rbx
    test r12, r12
    jz .zero
    cmp r13, 1
    jne .two
    lea rsi, [fmt_n]
    mov rdx, r12
    xor eax, eax
    call sprintf wrt ..plt
    jmp .out
.zero:
    mov rdx, 0
    mov rcx, 1
    lea rsi, [fmt_nd]
    xor eax, eax
    call sprintf wrt ..plt
    jmp .out
.two:
    lea rsi, [fmt_nd]
    mov rdx, r12
    mov rcx, r13
    xor eax, eax
    call sprintf wrt ..plt
.out:
    mov rax, rbx
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

gcd592:
    mov rax, rdi
    test rax, rax
    jns .a
    neg rax
.a:
    mov rdx, rsi
    test rdx, rdx
    jns .b
    neg rdx
.b:
    mov r8, rax
    mov r9, rdx
.l:
    test r9, r9
    jz .d
    mov rax, r8
    xor edx, edx
    div r9
    mov r8, r9
    mov r9, rdx
    jmp .l
.d:
    mov rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits