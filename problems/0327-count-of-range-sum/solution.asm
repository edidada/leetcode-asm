global countRangeSum

section .bss
pref327: resq 100005
tmp327: resq 100005

section .data
lower327: dq 0
upper327: dq 0

section .text
; esi=lo, edx=hi -> rax = count
cdq327:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    lea rax, [rel pref327]
    mov [rsp], rax
    lea rax, [rel tmp327]
    mov [rsp+8], rax
    mov rax, [rel lower327]
    mov [rsp+16], rax
    mov rax, [rel upper327]
    mov [rsp+24], rax
    mov ebx, esi
    mov ebp, edx
    mov eax, ebp
    sub eax, ebx
    cmp eax, 2
    jl .zero
    mov r12d, ebx
    add r12d, ebp
    shr r12d, 1
    mov esi, ebx
    mov edx, r12d
    call cdq327
    mov r13, rax
    mov esi, r12d
    mov edx, ebp
    call cdq327
    add r13, rax
    mov r14d, r12d
    mov r15d, r12d
    mov ecx, ebx
.cl:
    cmp ecx, r12d
    jge .cld
    mov rdx, [rsp]
    mov rax, [rdx+rcx*8]
    add rax, [rsp+16]
.a1:
    cmp r14d, ebp
    jge .a1d
    mov rdi, [rdx+r14*8]
    cmp rdi, rax
    jge .a1d
    inc r14d
    jmp .a1
.a1d:
    mov rax, [rdx+rcx*8]
    add rax, [rsp+24]
.a2:
    cmp r15d, ebp
    jge .a2d
    mov rdi, [rdx+r15*8]
    cmp rdi, rax
    jg .a2d
    inc r15d
    jmp .a2
.a2d:
    mov eax, r15d
    sub eax, r14d
    cdqe
    add r13, rax
    inc ecx
    jmp .cl
.cld:
    mov r14d, ebx
    mov r15d, r12d
    xor ecx, ecx
.ml:
    cmp r14d, r12d
    jge .mrestb
    cmp r15d, ebp
    jge .mresta
    mov rdx, [rsp]
    mov rax, [rdx+r14*8]
    mov rdi, [rdx+r15*8]
    cmp rax, rdi
    jle .takea
    mov rsi, [rsp+8]
    mov [rsi+rcx*8], rdi
    inc r15d
    jmp .mnext
.takea:
    mov rsi, [rsp+8]
    mov [rsi+rcx*8], rax
    inc r14d
.mnext:
    inc ecx
    jmp .ml
.mresta:
    cmp r14d, r12d
    jge .md
    mov rdx, [rsp]
    mov rax, [rdx+r14*8]
    mov rsi, [rsp+8]
    mov [rsi+rcx*8], rax
    inc r14d
    inc ecx
    jmp .mresta
.mrestb:
    cmp r15d, ebp
    jge .md
    mov rdx, [rsp]
    mov rax, [rdx+r15*8]
    mov rsi, [rsp+8]
    mov [rsi+rcx*8], rax
    inc r15d
    inc ecx
    jmp .mrestb
.md:
    xor ecx, ecx
    mov rdx, [rsp]
    mov rsi, [rsp+8]
.cb:
    mov eax, ebp
    sub eax, ebx
    cmp ecx, eax
    jge .cbd
    mov rax, [rsi+rcx*8]
    mov edi, ebx
    add edi, ecx
    mov [rdx+rdi*8], rax
    inc ecx
    jmp .cb
.cbd:
    mov rax, r13
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret
.zero:
    xor eax, eax
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

countRangeSum:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    movsxd rax, edx
    mov [rel lower327], rax
    movsxd rax, ecx
    mov [rel upper327], rax
    lea rdx, [rel pref327]
    mov qword [rdx], 0
    xor ecx, ecx
.l:
    cmp ecx, r13d
    jge .d
    movsxd rax, dword [r12+rcx*4]
    add rax, [rdx+rcx*8]
    mov [rdx+rcx*8+8], rax
    inc ecx
    jmp .l
.d:
    xor esi, esi
    lea edx, [r13+1]
    call cdq327
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits