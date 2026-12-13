; LeetCode 301. Remove Invalid Parentheses
default rel
section .bss
res301: resq 4096
rc301: resd 1
b301: resb 64
section .data
gS301: dq 0
section .text
extern malloc
extern strlen
extern strcmp
global removeInvalidParentheses

; dfs301(edi=i, esi=open, edx=lrem, ecx=rrem, r8d=len)
dfs301:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov ebx, edi
    mov ebp, esi
    mov r12d, edx
    mov r13d, ecx
    mov r14d, r8d
    mov r15, [rel gS301]
    movsxd rax, ebx
    movzx eax, byte [r15+rax]
    test eax, eax
    jnz .have
    test r12d, r12d
    jnz .ret
    test r13d, r13d
    jnz .ret
    test ebp, ebp
    jnz .ret
    lea r10, [rel b301]
    movsxd rdx, r14d
    mov byte [r10+rdx], 0
    mov dword [rsp], 0
.ded:
    mov ecx, [rsp]
    cmp ecx, [rel rc301]
    jge .addnew
    lea rax, [rel res301]
    movsxd rdx, ecx
    mov rdi, [rax+rdx*8]
    lea rsi, [rel b301]
    call strcmp wrt ..plt
    test eax, eax
    jz .ret
    inc dword [rsp]
    jmp .ded
.addnew:
    cmp dword [rel rc301], 4095
    jge .ret
    movsxd rdi, r14d
    inc rdi
    call malloc wrt ..plt
    mov r8, rax
    lea rsi, [rel b301]
    mov rdi, r8
    movsxd rcx, r14d
    rep movsb
    mov byte [rdi], 0
    movsxd rcx, dword [rel rc301]
    lea rax, [rel res301]
    mov [rax+rcx*8], r8
    inc dword [rel rc301]
    jmp .ret
.have:
    cmp eax, '('
    je .open
    cmp eax, ')'
    je .close
    lea r10, [rel b301]
    movsxd rdx, r14d
    mov [r10+rdx], al
    mov edi, ebx
    inc edi
    mov esi, ebp
    mov edx, r12d
    mov ecx, r13d
    mov r8d, r14d
    inc r8d
    call dfs301
    jmp .ret
.open:
    lea r10, [rel b301]
    movsxd rdx, r14d
    mov byte [r10+rdx], '('
    mov edi, ebx
    inc edi
    mov esi, ebp
    inc esi
    mov edx, r12d
    mov ecx, r13d
    mov r8d, r14d
    inc r8d
    call dfs301
    test r12d, r12d
    jz .ret
    mov edi, ebx
    inc edi
    mov esi, ebp
    mov edx, r12d
    dec edx
    mov ecx, r13d
    mov r8d, r14d
    call dfs301
    jmp .ret
.close:
    test ebp, ebp
    jz .rmclose
    lea r10, [rel b301]
    movsxd rdx, r14d
    mov byte [r10+rdx], ')'
    mov edi, ebx
    inc edi
    mov esi, ebp
    dec esi
    mov edx, r12d
    mov ecx, r13d
    mov r8d, r14d
    inc r8d
    call dfs301
.rmclose:
    test r13d, r13d
    jz .ret
    mov edi, ebx
    inc edi
    mov esi, ebp
    mov edx, r12d
    mov ecx, r13d
    dec ecx
    mov r8d, r14d
    call dfs301
.ret:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; char **removeInvalidParentheses(char *s, int *returnSize)
removeInvalidParentheses:
    push rbx
    push rbp
    push r12
    push r13
    sub rsp, 8
    mov rbx, rdi
    mov r12, rsi
    mov [rel gS301], rdi
    mov dword [rel rc301], 0
    call strlen wrt ..plt
    mov r13d, eax
    xor ebp, ebp
    xor r8d, r8d
    xor ecx, ecx
.f:
    cmp ecx, r13d
    jge .fd
    movsxd rax, ecx
    movzx eax, byte [rbx+rax]
    cmp eax, '('
    jne .f1
    inc ebp
    jmp .f2
.f1:
    cmp eax, ')'
    jne .f2
    test ebp, ebp
    jz .f3
    dec ebp
    jmp .f2
.f3:
    inc r8d
.f2:
    inc ecx
    jmp .f
.fd:
    xor ebp, ebp
    xor r9d, r9d
    mov ecx, r13d
    dec ecx
.b:
    test ecx, ecx
    js .bd
    movsxd rax, ecx
    movzx eax, byte [rbx+rax]
    cmp eax, ')'
    jne .b1
    inc ebp
    jmp .b2
.b1:
    cmp eax, '('
    jne .b2
    test ebp, ebp
    jz .b3
    dec ebp
    jmp .b2
.b3:
    inc r9d
.b2:
    dec ecx
    jmp .b
.bd:
    mov edx, r9d
    mov ecx, r8d
    xor edi, edi
    xor esi, esi
    xor r8d, r8d
    call dfs301
    mov eax, [rel rc301]
    mov [r12], eax
    lea rax, [rel res301]
    add rsp, 8
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits