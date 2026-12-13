; LeetCode 282. Expression Add Operators
default rel
section .bss
res282: resq 20000
rc282: resd 1
b282: resb 64
section .data
gNum282: dq 0
gN282: dd 0
gTgt282: dd 0
section .text
extern malloc
extern strlen
global addOperators

; dfs282(edi=i, rsi=val, rdx=prev, ecx=len)
dfs282:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov ebx, edi
    mov r12, rsi
    mov r13, rdx
    mov r14d, ecx
    mov ebp, [rel gN282]
    mov r15, [rel gNum282]
    cmp ebx, ebp
    jl .loop
    movsxd rax, dword [rel gTgt282]
    cmp r12, rax
    jne .ret
    cmp dword [rel rc282], 19999
    jge .ret
    movsxd rdi, r14d
    inc rdi
    call malloc wrt ..plt
    mov r8, rax
    lea rsi, [rel b282]
    mov rdi, r8
    movsxd rcx, r14d
    rep movsb
    mov byte [rdi], 0
    movsxd rcx, dword [rel rc282]
    lea rax, [rel res282]
    mov [rax + rcx*8], r8
    inc dword [rel rc282]
    jmp .ret
.loop:
    mov eax, r14d
    test ebx, ebx
    jz .nooff
    inc eax
.nooff:
    mov [rsp], eax
    mov [rsp+8], r14d
    mov [rsp+16], ebx
.jl:
    mov eax, [rsp+16]
    cmp eax, ebp
    jge .ret
    cmp eax, ebx
    je .nz
    movsxd rcx, ebx
    cmp byte [r15+rcx], '0'
    je .ret
.nz:
    lea r10, [rel b282]
    mov ecx, [rsp]
    mov edx, [rsp+16]
    sub edx, ebx
    add ecx, edx
    movsxd rdx, ecx
    mov eax, [rsp+16]
    movsxd rax, eax
    mov al, [r15+rax]
    mov [r10+rdx], al
    inc ecx
    mov [rsp+32], ecx
    xor r8d, r8d
    mov ecx, ebx
.pl:
    cmp ecx, [rsp+16]
    jg .pld
    movsxd rax, ecx
    movzx edx, byte [r15+rax]
    sub edx, 48
    imul r8d, r8d, 10
    add r8d, edx
    inc ecx
    jmp .pl
.pld:
    movsxd r8, r8d
    mov [rsp+24], r8
    mov ecx, [rsp+32]
    movsxd rdx, ecx
    mov byte [r10+rdx], 0
    test ebx, ebx
    jnz .ops
    mov edi, [rsp+16]
    inc edi
    mov rsi, r8
    mov rdx, r8
    mov ecx, [rsp+32]
    call dfs282
    jmp .next
.ops:
    lea r10, [rel b282]
    mov ecx, [rsp+8]
    movsxd rdx, ecx
    mov byte [r10+rdx], '+'
    mov edi, [rsp+16]
    inc edi
    mov rsi, r12
    add rsi, [rsp+24]
    mov rdx, [rsp+24]
    mov ecx, [rsp+32]
    call dfs282
    lea r10, [rel b282]
    mov ecx, [rsp+8]
    movsxd rdx, ecx
    mov byte [r10+rdx], '-'
    mov edi, [rsp+16]
    inc edi
    mov rsi, r12
    sub rsi, [rsp+24]
    mov rdx, [rsp+24]
    neg rdx
    mov ecx, [rsp+32]
    call dfs282
    lea r10, [rel b282]
    mov ecx, [rsp+8]
    movsxd rdx, ecx
    mov byte [r10+rdx], '*'
    mov edi, [rsp+16]
    inc edi
    mov rax, [rsp+24]
    mov rdx, r13
    imul rdx, rax
    mov rsi, r12
    sub rsi, r13
    add rsi, rdx
    mov ecx, [rsp+32]
    call dfs282
.next:
    inc dword [rsp+16]
    jmp .jl
.ret:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; char **addOperators(char *num, int target, int *returnSize)
addOperators:
    push rbx
    push r12
    sub rsp, 8
    mov rbx, rsi
    mov [rel gNum282], rdi
    mov [rel gTgt282], edx
    mov dword [rel rc282], 0
    call strlen wrt ..plt
    mov [rel gN282], eax
    xor edi, edi
    xor esi, esi
    xor edx, edx
    xor ecx, ecx
    call dfs282
    mov eax, [rel rc282]
    mov [rbx], eax
    lea rax, [rel res282]
    add rsp, 8
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits