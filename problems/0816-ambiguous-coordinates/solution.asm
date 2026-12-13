; LeetCode 816. Ambiguous Coordinates
default rel
section .bss
out816: resq 4096
c816:   resd 1
bA816:  resb 16*24
bB816:  resb 16*24
section .rodata
fmt816: db "(%s, %s)", 0
section .text
global ambiguousCoordinates
extern malloc
extern sprintf
extern strlen

; char **ambiguousCoordinates(char *s, int *returnSize)
ambiguousCoordinates:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi               ; s
    mov r13, rsi               ; returnSize
    lea rbx, [r12+1]           ; 数字串起点
    mov rdi, r12
    call strlen wrt ..plt
    sub eax, 2
    mov r14d, eax              ; L
    mov dword [rel c816], 0
    mov r15d, 1
.split:
    cmp r15d, r14d
    jge .sdone
    mov rdi, rbx
    mov esi, r15d
    lea rdx, [rel bA816]
    lea rcx, [rsp]
    call mkforms816
    lea rdi, [rbx + r15]
    mov esi, r14d
    sub esi, r15d
    lea rdx, [rel bB816]
    lea rcx, [rsp+8]
    call mkforms816
    mov dword [rsp+16], 0
.al:
    mov eax, [rsp+16]
    cmp eax, [rsp]
    jge .snext
    mov dword [rsp+24], 0
.bl:
    mov eax, [rsp+24]
    cmp eax, [rsp+8]
    jge .anext
    mov edi, 32
    call malloc wrt ..plt
    mov [rsp+32], rax
    mov rdi, rax
    lea rsi, [rel fmt816]
    mov eax, [rsp+16]
    shl eax, 4
    lea rdx, [rel bA816]
    add rdx, rax
    mov eax, [rsp+24]
    shl eax, 4
    lea rcx, [rel bB816]
    add rcx, rax
    xor eax, eax
    call sprintf wrt ..plt
    mov rax, [rsp+32]
    mov ecx, [rel c816]
    lea rdx, [rel out816]
    mov [rdx + rcx*8], rax
    inc dword [rel c816]
    inc dword [rsp+24]
    jmp .bl
.anext:
    inc dword [rsp+16]
    jmp .al
.snext:
    inc r15d
    jmp .split
.sdone:
    mov eax, [rel c816]
    mov [r13], eax
    mov edi, eax
    shl rdi, 3
    call malloc wrt ..plt
    mov rbx, rax
    xor ecx, ecx
    lea rdx, [rel out816]
.cpl:
    cmp ecx, [rel c816]
    jge .cpd
    mov r8, [rdx + rcx*8]
    mov [rbx + rcx*8], r8
    inc ecx
    jmp .cpl
.cpd:
    mov rax, rbx
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; mkforms816(src, L, dst, cntptr)：把 src 的合法表示写入 dst（每项 16 字节）
mkforms816:
    push rbx
    push rbp
    push r12
    push r13
    sub rsp, 8
    mov rbx, rdi
    mov ebp, esi
    mov r12, rdx
    mov r13, rcx
    mov dword [r13], 0
    cmp ebp, 1
    je .nopoint
    cmp byte [rbx], '0'
    je .pt
.nopoint:
    xor ecx, ecx
.np1:
    cmp ecx, ebp
    jge .np2
    mov al, [rbx+rcx]
    mov [r12+rcx], al
    inc ecx
    jmp .np1
.np2:
    mov byte [r12+rbp], 0
    inc dword [r13]
    add r12, 16
.pt:
    cmp ebp, 2
    jl .fdone
    mov r8d, 1
    lea r9d, [rbp+1]
.kl:
    cmp r8d, ebp
    jge .fdone
    cmp byte [rbx+rbp-1], '0'
    je .knext
    cmp r8d, 1
    je .ok
    cmp byte [rbx], '0'
    je .knext
.ok:
    xor ecx, ecx
.b1:
    cmp ecx, r8d
    jge .b2
    mov al, [rbx+rcx]
    mov [r12+rcx], al
    inc ecx
    jmp .b1
.b2:
    mov byte [r12+rcx], '.'
    inc ecx
.b3:
    cmp ecx, r9d
    jge .b4
    lea edx, [rcx-1]
    mov al, [rbx+rdx]
    mov [r12+rcx], al
    inc ecx
    jmp .b3
.b4:
    mov byte [r12+rcx], 0
    inc dword [r13]
    add r12, 16
.knext:
    inc r8d
    jmp .kl
.fdone:
    add rsp, 8
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits