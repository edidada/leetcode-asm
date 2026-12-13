global getMaxRepetitions

section .bss
nxt466: resd 105
add466: resd 105
seen466: resd 105
wrp466: resq 105

section .text
getMaxRepetitions:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 56
    mov r12, rdi
    mov r13d, esi
    mov r14, rdx
    mov r15d, ecx
    mov [rsp+48], ecx
    xor ecx, ecx
.len1:
    cmp byte [r12+rcx], 0
    je .len1d
    inc ecx
    jmp .len1
.len1d:
    mov [rsp], ecx
    xor ecx, ecx
.len2:
    cmp byte [r14+rcx], 0
    je .len2d
    inc ecx
    jmp .len2
.len2d:
    mov [rsp+8], ecx
    xor ebx, ebx
.pre:
    cmp ebx, [rsp+8]
    jge .pred
    mov ecx, ebx
    xor r8d, r8d
    xor r9d, r9d
.scan:
    cmp r9d, [rsp]
    jge .scand
    movzx eax, byte [r12+r9]
    movzx edx, byte [r14+rcx]
    cmp eax, edx
    jne .sn
    inc ecx
    cmp ecx, [rsp+8]
    jl .sn
    xor ecx, ecx
    inc r8d
.sn:
    inc r9d
    jmp .scan
.scand:
    lea r10, [rel nxt466]
    mov [r10+rbx*4], ecx
    lea r11, [rel add466]
    mov [r11+rbx*4], r8d
    inc ebx
    jmp .pre
.pred:
    lea r10, [rel seen466]
    xor eax, eax
.clr:
    cmp eax, [rsp+8]
    jge .clrd
    mov dword [r10+rax*4], 0
    inc eax
    jmp .clr
.clrd:
    xor ebx, ebx
    xor r15d, r15d
    xor ebp, ebp
    mov dword [rsp+16], 0
.loop:
    cmp ebx, r13d
    jge .loopd
    lea r10, [rel seen466]
    lea r11, [rel wrp466]
    mov eax, [r10+r15*4]
    test eax, eax
    jnz .cyc
    lea eax, [rbx+1]
    mov [r10+r15*4], eax
    mov [r11+r15*8], rbp
    lea rax, [rel add466]
    mov ecx, [rax+r15*4]
    add rbp, rcx
    lea rax, [rel nxt466]
    mov r15d, [rax+r15*4]
    inc ebx
    jmp .loop
.cyc:
    cmp dword [rsp+16], 0
    jne .step
    mov dword [rsp+16], 1
    dec eax
    mov ecx, ebx
    sub ecx, eax
    mov [rsp+24], ecx
    mov rax, [r11+r15*8]
    mov rdx, rbp
    sub rdx, rax
    mov [rsp+32], rdx
    mov eax, r13d
    sub eax, ebx
    xor edx, edx
    div ecx
    mov [rsp+40], eax
    mov rcx, [rsp+32]
    imul rcx, rax
    add rbp, rcx
    mov eax, [rsp+40]
    mov ecx, [rsp+24]
    imul eax, ecx
    add ebx, eax
.step:
    cmp ebx, r13d
    jge .loopd
    lea rax, [rel add466]
    mov ecx, [rax+r15*4]
    add rbp, rcx
    lea rax, [rel nxt466]
    mov r15d, [rax+r15*4]
    inc ebx
    jmp .loop
.loopd:
    mov rax, rbp
    xor edx, edx
    mov ecx, [rsp+48]
    test ecx, ecx
    jz .zero
    div rcx
    jmp .out
.zero:    xor eax, eax
.out:
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits