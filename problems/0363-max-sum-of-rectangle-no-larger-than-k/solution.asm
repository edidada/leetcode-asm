global maxSumSubmatrix

section .bss
cs363: resd 105
p363: resd 110
s363: resd 110

section .text
; matrix=rdi, m=esi, colSize=rdx, k=ecx -> int
maxSumSubmatrix:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi
    mov r13d, esi
    mov r15d, ecx
    mov eax, [rdx]
    mov [rsp+8], eax
    mov dword [rsp], 0x80000000
    xor ebx, ebx
.top:
    cmp ebx, r13d
    jge .topd
    xor ecx, ecx
.cc:
    mov eax, [rsp+8]
    cmp ecx, eax
    jge .ccd
    lea rdx, [rel cs363]
    mov dword [rdx+rcx*4], 0
    inc ecx
    jmp .cc
.ccd:
    mov ebp, ebx
.bot:
    cmp ebp, r13d
    jge .botd
    mov rax, [r12+rbp*8]
    lea rdx, [rel cs363]
    xor ecx, ecx
.ad:
    mov r8d, [rsp+8]
    cmp ecx, r8d
    jge .add
    mov r9d, [rax+rcx*4]
    add [rdx+rcx*4], r9d
    inc ecx
    jmp .ad
.add:
    lea rsi, [rel p363]
    mov dword [rsi], 0
    xor ecx, ecx
    xor r8d, r8d
.pf:
    mov r9d, [rsp+8]
    cmp ecx, r9d
    jge .pfd
    mov r10d, [rdx+rcx*4]
    add r8d, r10d
    mov [rsi+rcx*4+4], r8d
    inc ecx
    jmp .pf
.pfd:
    lea rdi, [rel s363]
    mov dword [rdi], 0
    mov dword [rsp+24], 1
    mov dword [rsp+32], 1
.jl:
    mov r9d, [rsp+8]
    mov ecx, [rsp+32]
    cmp ecx, r9d
    jg .jld
    mov eax, [rsi+rcx*4]
    mov [rsp+16], eax
    sub eax, r15d
    mov [rsp+20], eax
    xor edx, edx
    mov r10d, [rsp+24]
.bs:
    cmp edx, r10d
    jge .bsd
    mov r11d, edx
    add r11d, r10d
    sar r11d, 1
    mov eax, [rdi+r11*4]
    cmp eax, [rsp+20]
    jl .blo
    mov r10d, r11d
    jmp .bs
.blo:
    mov edx, r11d
    inc edx
    jmp .bs
.bsd:
    cmp edx, [rsp+24]
    jge .noch
    mov eax, [rdi+rdx*4]
    mov r8d, [rsp+16]
    sub r8d, eax
    cmp r8d, [rsp]
    jle .noch
    mov [rsp], r8d
.noch:
    mov r10d, [rsp+24]
.ins:
    test r10d, r10d
    jle .insd
    mov eax, [rdi+r10*4-4]
    cmp eax, [rsp+16]
    jle .insd
    mov [rdi+r10*4], eax
    dec r10d
    jmp .ins
.insd:
    mov eax, [rsp+16]
    mov [rdi+r10*4], eax
    inc r10d
    mov [rsp+24], r10d
    mov eax, [rsp+32]
    inc eax
    mov [rsp+32], eax
    jmp .jl
.jld:
    inc ebp
    jmp .bot
.botd:
    inc ebx
    jmp .top
.topd:
    mov eax, [rsp]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits