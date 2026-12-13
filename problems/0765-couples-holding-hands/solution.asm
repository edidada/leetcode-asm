; LeetCode 765. Couples Holding Hands
; int minSwapsCouples(int *row, int rowSize)
;
; 贪心：逐对检查，若不配对就把情侣的另一半换到相邻位置，每次交换至少修好一对。

default rel

section .bss
pos765: resd 128

section .text

global minSwapsCouples
minSwapsCouples:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [pos765]
    xor     ecx, ecx
.p:
    cmp     ecx, r13d
    jge     .pd
    mov     eax, [r12 + rcx*4]
    mov     [r14 + rax*4], ecx
    inc     ecx
    jmp     .p
.pd:
    xor     ebx, ebx
    xor     ecx, ecx
.i:
    cmp     ecx, r13d
    jge     .idone
    mov     eax, [r12 + rcx*4]
    xor     eax, 1
    cmp     eax, [r12 + rcx*4 + 4]
    je      .n
    mov     edx, [r14 + rax*4]
    mov     esi, [r12 + rcx*4 + 4]
    mov     [r12 + rcx*4 + 4], eax
    mov     [r12 + rdx*4], esi
    lea     edi, [rcx + 1]
    mov     [r14 + rax*4], edi
    mov     [r14 + rsi*4], edx
    inc     ebx
.n:
    add     ecx, 2
    jmp     .i
.idone:
    mov     eax, ebx
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
