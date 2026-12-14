; LeetCode 782. Transform to Chessboard
default rel
section .text
global movesToChessboard

; movesToChessboard(rdi = board, esi = n, rdx = colSize) -> eax
movesToChessboard:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi
    mov r13d, esi
    mov rax, [r12]
    mov r14d, [rax]
    xor ebx, ebx
.i:
    cmp ebx, r13d
    jge .next1
    mov rax, [r12+rbx*8]
    mov r15d, [rax]
    xor ebp, ebp
.j:
    cmp ebp, r13d
    jge .inext
    mov rdx, [r12+rbx*8]
    movsxd rcx, ebp
    mov edx, [rdx+rcx*4]
    mov rax, [r12]
    movsxd rcx, ebp
    xor edx, [rax+rcx*4]
    xor edx, r15d
    xor edx, r14d
    test edx, edx
    jnz .bad
    inc ebp
    jmp .j
.inext:
    inc ebx
    jmp .i
.next1:
    xor ebx, ebx
    xor ebp, ebp
.c1:
    cmp ebx, r13d
    jge .c2
    mov rax, [r12+rbx*8]
    mov ecx, [rax]
    add ebp, ecx
    inc ebx
    jmp .c1
.c2:
    mov r15d, ebp
    mov rax, [r12]
    xor ebx, ebx
    xor ebp, ebp
.c3:
    cmp ebx, r13d
    jge .c4
    movsxd rcx, ebx
    add ebp, [rax+rcx*4]
    inc ebx
    jmp .c3
.c4:
    mov ecx, r13d
    shr ecx, 1
    test r13d, 1
    jnz .odd
    cmp r15d, ecx
    jne .bad
    cmp ebp, ecx
    jne .bad
    xor r8d, r8d
    xor r9d, r9d
    xor ebx, ebx
.e1:
    cmp ebx, r13d
    jge .e2
    mov rax, [r12+rbx*8]
    mov r10d, [rax]
    test ebx, 1
    jz .even
    test r10d, r10d
    jz .e1n
    inc r8d
    jmp .e1n
.even:
    test r10d, r10d
    jz .e1n
    inc r9d
.e1n:
    inc ebx
    jmp .e1
.e2:
    mov rax, [r12]
    mov r11d, 0
    mov r10d, 0
    xor ebx, ebx
.f1:
    cmp ebx, r13d
    jge .f2
    movsxd rcx, ebx
    mov edx, [rax+rcx*4]
    test ebx, 1
    jz .feven
    test edx, edx
    jz .f1n
    inc r11d
    jmp .f1n
.feven:
    test edx, edx
    jz .f1n
    inc r10d
.f1n:
    inc ebx
    jmp .f1
.f2:
    mov eax, r8d
    cmp eax, r9d
    jle .r_ok
    mov eax, r9d
.r_ok:
    mov ecx, r11d
    cmp ecx, r10d
    jle .c_ok
    mov ecx, r10d
.c_ok:
    add eax, ecx
    jmp .ret
.odd:
    mov edx, ecx
    inc edx
    cmp r15d, ecx
    je .orf
    cmp r15d, edx
    jne .bad
    xor r8d, r8d
    xor ebx, ebx
.o1:
    cmp ebx, r13d
    jge .o2
    test ebx, 1
    jz .o1n
    mov rax, [r12+rbx*8]
    mov r10d, [rax]
    add r8d, r10d
.o1n:
    inc ebx
    jmp .o1
.orf:
    xor r8d, r8d
    xor ebx, ebx
.o3:
    cmp ebx, r13d
    jge .o2
    test ebx, 1
    jnz .o3n
    mov rax, [r12+rbx*8]
    mov r10d, [rax]
    add r8d, r10d
.o3n:
    inc ebx
    jmp .o3
.o2:
    mov rax, [r12]
    cmp ebp, ecx
    je .ocf
    cmp ebp, edx
    jne .bad
    xor r9d, r9d
    xor ebx, ebx
.o4:
    cmp ebx, r13d
    jge .o5
    test ebx, 1
    jz .o4n
    movsxd rcx, ebx
    add r9d, [rax+rcx*4]
.o4n:
    inc ebx
    jmp .o4
.ocf:
    xor r9d, r9d
    xor ebx, ebx
.o6:
    cmp ebx, r13d
    jge .o5
    test ebx, 1
    jnz .o6n
    movsxd rcx, ebx
    add r9d, [rax+rcx*4]
.o6n:
    inc ebx
    jmp .o6
.o5:
    mov eax, r8d
    add eax, r9d
    jmp .ret
.bad:
    mov eax, -1
.ret:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
