; LeetCode 949. Largest Time for Given Digits
; char* largestTimeFromDigits(int* arr, int arrSize)
;
; 枚举 4 个数字的所有排列，取合法（HH < 24、MM < 60）的最大时刻。

section .bss
align 4
bd:   resd 4
best: resd 1
out:  resb 8

section .text
global largestTimeFromDigits
largestTimeFromDigits:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel best]
    mov     dword [r13], -1
    lea     r14, [rel bd]

    xor     ecx, ecx           ; i
.l1:
    cmp     ecx, r12d
    jge     .d1
    xor     edx, edx           ; j
.l2:
    cmp     edx, r12d
    jge     .d2
    cmp     edx, ecx
    je      .e2
    xor     r8d, r8d           ; k
.l3:
    cmp     r8d, r12d
    jge     .d3
    cmp     r8d, ecx
    je      .e3
    cmp     r8d, edx
    je      .e3
    xor     r9d, r9d           ; l
.l4:
    cmp     r9d, r12d
    jge     .d4
    cmp     r9d, ecx
    je      .e4
    cmp     r9d, edx
    je      .e4
    cmp     r9d, r8d
    je      .e4
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    imul    eax, eax, 10
    movsxd  r10, edx
    add     eax, [rbx + r10*4]      ; hh
    cmp     eax, 24
    jge     .e4
    movsxd  r10, r8d
    mov     r11d, [rbx + r10*4]
    imul    r11d, r11d, 10
    movsxd  r10, r9d
    add     r11d, [rbx + r10*4]     ; mm
    cmp     r11d, 60
    jge     .e4
    mov     r10d, eax
    imul    r10d, r10d, 60
    add     r10d, r11d
    cmp     r10d, [r13]
    jle     .e4
    mov     [r13], r10d
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    mov     [r14], eax
    movsxd  r10, edx
    mov     r10d, [rbx + r10*4]
    mov     [r14 + 4], r10d
    movsxd  r10, r8d
    mov     r10d, [rbx + r10*4]
    mov     [r14 + 8], r10d
    movsxd  r10, r9d
    mov     r10d, [rbx + r10*4]
    mov     [r14 + 12], r10d
.e4:
    inc     r9d
    jmp     .l4
.d4:
    inc     r8d
    jmp     .l3
.e3:
    inc     r8d
    jmp     .l3
.d3:
    inc     edx
    jmp     .l2
.e2:
    inc     edx
    jmp     .l2
.d2:
    inc     ecx
    jmp     .l1
.d1:
    lea     rdi, [rel out]
    cmp     dword [r13], 0
    jge     .fmt
    mov     byte [rdi], 0
    mov     rax, rdi
    jmp     .ret
.fmt:
    mov     eax, [r14]
    add     al, '0'
    mov     [rdi], al
    mov     eax, [r14 + 4]
    add     al, '0'
    mov     [rdi + 1], al
    mov     byte [rdi + 2], ':'
    mov     eax, [r14 + 8]
    add     al, '0'
    mov     [rdi + 3], al
    mov     eax, [r14 + 12]
    add     al, '0'
    mov     [rdi + 4], al
    mov     byte [rdi + 5], 0
    mov     rax, rdi
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits