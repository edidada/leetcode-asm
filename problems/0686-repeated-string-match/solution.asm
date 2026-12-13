; LeetCode 686. Repeated String Match
default rel
section .text
extern strlen
extern strstr
extern malloc
global repeatedStringMatch

; int repeatedStringMatch(char *a, char *b)
; 令 rep = ceil(len(b)/len(a))，只需检查 rep 份与 rep+1 份 a 的拼接是否包含 b。
repeatedStringMatch:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 16
    ; [rsp]=rep [rsp+8]=buf
    mov r12, rdi
    mov r13, rsi
    mov rdi, r12
    call strlen wrt ..plt
    mov r14, rax
    mov rdi, r13
    call strlen wrt ..plt
    add rax, r14
    dec rax
    xor edx, edx
    div r14
    mov [rsp], rax
    lea rcx, [rax + 1]
    imul rcx, r14
    inc rcx
    mov rdi, rcx
    call malloc wrt ..plt
    mov [rsp+8], rax
    xor r8, r8
.f1:
    cmp r8, [rsp]
    jge .f1d
    mov rdi, r8
    imul rdi, r14
    add rdi, [rsp+8]
    mov rsi, r12
    mov rcx, r14
    rep movsb
    inc r8
    jmp .f1
.f1d:
    mov rax, [rsp]
    imul rax, r14
    add rax, [rsp+8]
    mov byte [rax], 0
    mov rdi, [rsp+8]
    mov rsi, r13
    call strstr wrt ..plt
    test rax, rax
    jz .try2
    mov rax, [rsp]
    jmp .out
.try2:
    mov rdi, [rsp]
    imul rdi, r14
    add rdi, [rsp+8]
    mov rsi, r12
    mov rcx, r14
    rep movsb
    mov rax, [rsp]
    inc rax
    imul rax, r14
    add rax, [rsp+8]
    mov byte [rax], 0
    mov rdi, [rsp+8]
    mov rsi, r13
    call strstr wrt ..plt
    test rax, rax
    jz .none
    mov rax, [rsp]
    inc rax
    jmp .out
.none:
    mov rax, -1
.out:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits