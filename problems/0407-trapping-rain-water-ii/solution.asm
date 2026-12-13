global trapRainWater

section .bss
lv407: resd 40005

section .text
trapRainWater:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi
    mov r13d, esi
    mov r15d, [rdx]
    mov eax, r13d
    imul eax, r15d
    mov [rsp+8], eax
    xor ebx, ebx
.init:
    cmp ebx, [rsp+8]
    jge .initd
    mov eax, ebx
    xor edx, edx
    div r15d
    mov r8d, edx
    mov r9d, eax
    mov ecx, 1000000000
    test r9d, r9d
    jz .bnd
    mov ecx, r13d
    dec ecx
    cmp r9d, ecx
    je .bnd
    test r8d, r8d
    jz .bnd
    mov ecx, r15d
    dec ecx
    cmp r8d, ecx
    je .bnd
    mov ecx, 1000000000
    jmp .st
.bnd:
    mov rdx, [r12+r9*8]
    mov ecx, [rdx+r8*4]
.st:
    lea rax, [rel lv407]
    mov [rax+rbx*4], ecx
    inc ebx
    jmp .init
.initd:
.loop:
    mov dword [rsp+16], 0
    xor ebx, ebx
.sweep:
    cmp ebx, [rsp+8]
    jge .sweepd
    mov eax, ebx
    xor edx, edx
    div r15d
    mov r8d, edx
    mov r9d, eax
    test r9d, r9d
    jz .snext
    mov ecx, r13d
    dec ecx
    cmp r9d, ecx
    je .snext
    test r8d, r8d
    jz .snext
    mov ecx, r15d
    dec ecx
    cmp r8d, ecx
    je .snext
    lea r10, [rel lv407]
    mov r11d, ebx
    sub r11d, r15d
    mov eax, [r10+r11*4]
    mov r11d, ebx
    add r11d, r15d
    mov ecx, [r10+r11*4]
    cmp eax, ecx
    jle .m1
    mov eax, ecx
.m1:
    mov r11d, ebx
    dec r11d
    mov ecx, [r10+r11*4]
    cmp eax, ecx
    jle .m2
    mov eax, ecx
.m2:
    mov r11d, ebx
    inc r11d
    mov ecx, [r10+r11*4]
    cmp eax, ecx
    jle .m3
    mov eax, ecx
.m3:
    mov rdx, [r12+r9*8]
    mov ecx, [rdx+r8*4]
    cmp eax, ecx
    jge .nw
    mov eax, ecx
.nw:
    mov ecx, [r10+rbx*4]
    cmp eax, ecx
    jge .snext
    mov [r10+rbx*4], eax
    mov dword [rsp+16], 1
.snext:
    inc ebx
    jmp .sweep
.sweepd:
    cmp dword [rsp+16], 0
    jne .loop
    xor ebx, ebx
    xor r14d, r14d
.sum:
    cmp ebx, [rsp+8]
    jge .sumd
    mov eax, ebx
    xor edx, edx
    div r15d
    mov r11d, edx
    lea r10, [rel lv407]
    mov ecx, [r10+rbx*4]
    mov rdx, [r12+rax*8]
    mov eax, [rdx+r11*4]
    sub ecx, eax
    add r14d, ecx
    inc ebx
    jmp .sum
.sumd:
    mov eax, r14d
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits