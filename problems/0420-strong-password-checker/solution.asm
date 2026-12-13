global strongPasswordChecker

section .text
strongPasswordChecker:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi
    xor r13d, r13d
.ln:
    cmp byte [r12+r13], 0
    je .lnd
    inc r13d
    jmp .ln
.lnd:
    xor r14d, r14d
    xor r15d, r15d
    xor ebx, ebx
    xor ecx, ecx
.ch:
    cmp ecx, r13d
    jge .chd
    movzx eax, byte [r12+rcx]
    cmp eax, 'a'
    jl .nu
    cmp eax, 'z'
    jg .nu
    mov r14d, 1
.nu:
    cmp eax, 'A'
    jl .nl
    cmp eax, 'Z'
    jg .nl
    mov r15d, 1
.nl:
    cmp eax, '0'
    jl .nx
    cmp eax, '9'
    jg .nx
    mov ebx, 1
.nx:
    inc ecx
    jmp .ch
.chd:
    mov eax, 3
    sub eax, r14d
    sub eax, r15d
    sub eax, ebx
    mov [rsp+8], eax
    cmp r13d, 6
    jge .ge6
    mov eax, 6
    sub eax, r13d
    mov ecx, [rsp+8]
    cmp eax, ecx
    jge .r1
    mov eax, ecx
.r1:
    jmp .out
.ge6:
    mov dword [rsp+16], 0
    mov dword [rsp+20], 0
    mov dword [rsp+24], 0
    mov dword [rsp+28], 0
    xor ecx, ecx
.run:
    cmp ecx, r13d
    jge .rund
    mov edx, ecx
.rx:
    cmp edx, r13d
    jge .rxd
    movzx eax, byte [r12+rdx]
    movzx r8d, byte [r12+rcx]
    cmp eax, r8d
    jne .rxd
    inc edx
    jmp .rx
.rxd:
    mov eax, edx
    sub eax, ecx
    mov r8d, eax
    cmp eax, 3
    jl .rnext
    xor edx, edx
    mov r10d, 3
    div r10d
    add [rsp+16], eax
    mov eax, r8d
    xor edx, edx
    mov r10d, 3
    div r10d
    test edx, edx
    jnz .c1
    inc dword [rsp+20]
    jmp .rnext
.c1:
    cmp edx, 1
    jne .rnext
    inc dword [rsp+24]
.rnext:
    mov ecx, r8d
    jmp .run

.rund:
    cmp r13d, 20
    jle .le20
    mov eax, r13d
    sub eax, 20
    mov [rsp+32], eax
    mov ecx, [rsp+20]
    cmp eax, ecx
    jle .u1b
    mov ecx, eax
.u1b:
    sub [rsp+16], ecx
    sub eax, ecx
    mov edx, eax
    sar edx, 1
    mov ecx, [rsp+24]
    cmp edx, ecx
    jle .u2b
    mov edx, ecx
.u2b:
    sub [rsp+16], edx
    mov ecx, edx
    add ecx, ecx
    sub eax, ecx
    xor edx, edx
    mov r10d, 3
    div r10d
    mov edx, eax
    mov ecx, [rsp+16]
    cmp edx, ecx
    jle .u3b
    mov edx, ecx
.u3b:
    sub [rsp+16], edx
    mov eax, [rsp+32]
    mov ecx, [rsp+8]
    mov edx, [rsp+16]
    cmp ecx, edx
    jge .mm
    mov ecx, edx
.mm:
    add eax, ecx
    jmp .out
.le20:
    mov eax, [rsp+8]
    mov ecx, [rsp+16]
    cmp eax, ecx
    jge .out
    mov eax, ecx
.out:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits