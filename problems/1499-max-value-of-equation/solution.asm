; LeetCode 1499. Max Value of Equation
; int findMaxValueOfEquation(int** points, int pointsSize, int* pointsColSize, int k)
;
; y_i + y_j + x_j - x_i = (y_j + x_j) + (y_i - x_i)，用单调队列维护窗口内最大的 (y - x)。

section .bss
dq99: resd 100005

section .text
global findMaxValueOfEquation
findMaxValueOfEquation:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, ecx                ; k
    lea     r14, [rel dq99]
    mov     r15d, 0x80000000         ; 答案
    xor     r8d, r8d                 ; head
    xor     r9d, r9d                 ; tail
    xor     ecx, ecx                 ; j
.l:
    cmp     ecx, r12d
    jge     .dn
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    mov     r10d, [rdx]              ; x
    mov     r11d, [rdx+4]            ; y
    ; 过期
.ex:
    cmp     r8d, r9d
    jge     .exd
    movsxd  rax, r8d
    mov     eax, [r14 + rax*4]
    movsxd  rax, eax
    mov     rdx, [rbx + rax*8]
    mov     edx, [rdx]
    mov     esi, r10d
    sub     esi, edx
    cmp     esi, r13d
    jle     .exd
    inc     r8d
    jmp     .ex
.exd:
    cmp     r8d, r9d
    jge     .push
    movsxd  rax, r8d
    mov     eax, [r14 + rax*4]
    movsxd  rax, eax
    mov     rdx, [rbx + rax*8]
    mov     edi, [rdx]               ; x_f
    mov     esi, [rdx+4]             ; y_f
    sub     esi, edi                 ; y_f - x_f
    add     esi, r11d
    add     esi, r10d                ; + y_j + x_j
    cmp     esi, r15d
    jle     .push
    mov     r15d, esi
.push:
    mov     esi, r11d
    sub     esi, r10d                ; 当前 y - x
.pb:
    cmp     r8d, r9d
    jge     .pbd
    mov     edx, r9d
    dec     edx
    movsxd  rax, edx
    mov     eax, [r14 + rax*4]
    movsxd  rax, eax
    mov     rdx, [rbx + rax*8]
    mov     edi, [rdx+4]
    sub     edi, [rdx]
    cmp     edi, esi
    jg      .pbd
    dec     r9d
    jmp     .pb
.pbd:
    movsxd  rax, r9d
    mov     [r14 + rax*4], ecx
    inc     r9d
    inc     ecx
    jmp     .l
.dn:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
