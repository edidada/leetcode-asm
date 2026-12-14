; LeetCode 741. Cherry Pickup
default rel
section .bss
pr741: resd 2601
cu741: resd 2601
section .text
global cherryPickup

%define NEG741 -1000000

; cherryPickup(rdi = grid, esi = n, rdx = colSize) -> eax
cherryPickup:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi
    mov r13d, esi
    lea r14, [rel pr741]
    lea r15, [rel cu741]
    xor ecx, ecx
.fp:
    cmp ecx, 2601
    jge .fp2
    mov dword [r14+rcx*4], NEG741
    inc ecx
    jmp .fp
.fp2:
    mov rax, [r12]
    mov eax, [rax]
    mov [r14], eax
    mov ebx, 1
.k:
    mov eax, r13d
    dec eax
    lea edx, [eax+eax]
    cmp ebx, edx
    jg .end
    xor ecx, ecx
.fc:
    cmp ecx, 2601
    jge .bnd
    mov dword [r15+rcx*4], NEG741
    inc ecx
    jmp .fc
.bnd:
    mov esi, ebx
    sub esi, eax
    cmp esi, 0
    jge .lo
    xor esi, esi
.lo:
    mov edi, eax
    cmp edi, ebx
    jle .hi
    mov edi, ebx
.hi:
    mov ebp, esi
.r1:
    cmp ebp, edi
    jg .knext
    mov r9d, ebx
    sub r9d, ebp
    mov rax, [r12+rbp*8]
    movsxd rcx, r9d
    cmp dword [rax+rcx*4], -1
    je .r1n
    mov r8d, esi
.r2:
    cmp r8d, edi
    jg .r1n
    mov r10d, ebx
    sub r10d, r8d
    mov rax, [r12+r8*8]
    movsxd rcx, r10d
    cmp dword [rax+rcx*4], -1
    je .r2n
    mov eax, NEG741
    imul ecx, ebp, 51
    add ecx, r8d
    movsxd rcx, ecx
    mov edx, [r14+rcx*4]
    cmp edx, eax
    jle .c1
    mov eax, edx
.c1:
    cmp ebp, 0
    jle .c2
    mov ecx, ebp
    dec ecx
    imul ecx, ecx, 51
    add ecx, r8d
    movsxd rcx, ecx
    mov edx, [r14+rcx*4]
    cmp edx, eax
    jle .c2
    mov eax, edx
.c2:
    cmp r8d, 0
    jle .c3
    imul ecx, ebp, 51
    add ecx, r8d
    dec ecx
    movsxd rcx, ecx
    mov edx, [r14+rcx*4]
    cmp edx, eax
    jle .c3
    mov eax, edx
.c3:
    cmp ebp, 0
    jle .c4
    cmp r8d, 0
    jle .c4
    mov ecx, ebp
    dec ecx
    imul ecx, ecx, 51
    add ecx, r8d
    dec ecx
    movsxd rcx, ecx
    mov edx, [r14+rcx*4]
    cmp edx, eax
    jle .c4
    mov eax, edx
.c4:
    cmp eax, -900000
    jl .r2n
    mov r11d, eax
    mov rax, [r12+rbp*8]
    movsxd rcx, r9d
    add r11d, [rax+rcx*4]
    cmp ebp, r8d
    je .same
    mov rax, [r12+r8*8]
    movsxd rcx, r10d
    add r11d, [rax+rcx*4]
.same:
    mov ecx, ebp
    imul ecx, ecx, 51
    add ecx, r8d
    movsxd rcx, ecx
    mov eax, [r15+rcx*4]
    cmp r11d, eax
    jle .r2n
    mov [r15+rcx*4], r11d
.r2n:
    inc r8d
    jmp .r2
.r1n:
    inc ebp
    jmp .r1
.knext:
    xchg r14, r15
    inc ebx
    jmp .k
.end:
    mov eax, r13d
    dec eax
    imul ecx, eax, 51
    add ecx, eax
    movsxd rcx, ecx
    mov eax, [r14+rcx*4]
    cmp eax, 0
    jge .ret
    xor eax, eax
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
