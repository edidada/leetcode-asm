; LeetCode 492. Construct the Rectangle
; int *constructRectangle(int area, int *returnSize)
;
; 从 floor(sqrt(area)) 向下找第一个能整除 area 的宽度 w，长度即 area/w。

default rel

section .bss
res492: resd 2

section .text

global constructRectangle
constructRectangle:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r12d, edi
    mov     r13, rsi
    mov     ecx, 1
    mov     r8d, 1
.loop:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, r12d
    jg      .sq
    mov     r8d, ecx
    inc     ecx
    jmp     .loop
.sq:
.dv:
    mov     eax, r12d
    xor     edx, edx
    div     r8d
    test    edx, edx
    jz      .found
    dec     r8d
    jmp     .dv
.found:
    lea     rcx, [res492]
    mov     [rcx], eax
    mov     [rcx + 4], r8d
    mov     dword [r13], 2
    lea     rax, [res492]
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
