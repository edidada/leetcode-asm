; LeetCode 629. K Inverse Pairs Array
default rel
section .bss
p629: resq 1005
c629: resq 1005
section .text
global kInversePairs

; kInversePairs(edi = n, esi = k) -> eax
kInversePairs:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov ebx, edi
    mov ebp, esi
    test ebp, ebp
    jz .one
    test ebx, ebx
    jz .zero
    lea rdi, [rel p629]
    xor eax, eax
    mov ecx, 1005
    rep stosq
    mov qword [rel p629], 1
    mov r12d, 1
.i:
    cmp r12d, ebx
    jg .done
    mov qword [rel c629], 1
    mov r13d, 1
.j:
    cmp r13d, ebp
    jg .jend
    lea rsi, [rel p629]
    lea rdx, [rel c629]
    movsxd rcx, r13d
    mov rax, [rdx+rcx*8-8]
    add rax, [rsi+rcx*8]
    mov r14d, r13d
    sub r14d, r12d
    jl .mod
    movsxd r14, r14d
    sub rax, [rsi+r14*8]
.mod:
    mov r15, 1000000007
    cmp rax, 0
    jge .pos
    add rax, r15
.pos:
    cmp rax, r15
    jl .store
    sub rax, r15
.store:
    mov [rdx+rcx*8], rax
    inc r13d
    jmp .j
.jend:
    lea rsi, [rel c629]
    lea rdi, [rel p629]
    mov ecx, ebp
    inc ecx
.cp:
    test ecx, ecx
    jz .cpd
    mov rax, [rsi]
    mov [rdi], rax
    add rsi, 8
    add rdi, 8
    dec ecx
    jmp .cp
.cpd:
    inc r12d
    jmp .i
.done:
    lea rdx, [rel p629]
    movsxd rcx, ebp
    mov rax, [rdx+rcx*8]
    jmp .ret
.one:
    mov eax, 1
    jmp .ret
.zero:
    xor eax, eax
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
