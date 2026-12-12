; LeetCode 3047. Find the Largest Area of Square Inside Two Rectangles
; long long largestSquareArea(int** bottomLeft, int bottomLeftSize, int* bottomLeftColSize, int** topRight, int topRightSize, int* topRightColSize)
;
default rel

section .text
global largestSquareArea
largestSquareArea:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12, rcx
    mov     r13d, esi
    xor     r14, r14
    xor     r8d, r8d
.ol:
    cmp     r8d, r13d
    jge     .old
    lea     r9d, [r8d + 1]
.il:
    cmp     r9d, r13d
    jge     .ild
    movsxd  rax, r8d
    mov     rdi, [rbx + rax*8]
    mov     rcx, [r12 + rax*8]
    movsxd  rax, r9d
    mov     rsi, [rbx + rax*8]
    mov     rdx, [r12 + rax*8]
    mov     eax, [rdi]
    cmp     eax, [rsi]
    jge     .x1a
    mov     eax, [rsi]
.x1a:
    mov     r10d, [rcx]
    cmp     r10d, [rdx]
    jle     .x2a
    mov     r10d, [rdx]
.x2a:
    sub     r10d, eax
    mov     eax, [rdi + 4]
    cmp     eax, [rsi + 4]
    jge     .y1a
    mov     eax, [rsi + 4]
.y1a:
    mov     r11d, [rcx + 4]
    cmp     r11d, [rdx + 4]
    jle     .y2a
    mov     r11d, [rdx + 4]
.y2a:
    sub     r11d, eax
    mov     eax, r10d
    cmp     r11d, eax
    jge     .m
    mov     eax, r11d
.m:
    movsxd  rax, eax
    cmp     rax, r14
    jle     .nx
    mov     r14, rax
.nx:
    inc     r9d
    jmp     .il
.ild:
    inc     r8d
    jmp     .ol
.old:
    mov     rax, r14
    imul    rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
