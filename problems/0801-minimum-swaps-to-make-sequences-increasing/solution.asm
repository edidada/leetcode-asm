; LeetCode 801. Minimum Swaps To Make Sequences Increasing
; int minSwap(int *nums1, int nums1Size, int *nums2, int nums2Size)
;
; dp：keep = 第 i 位不交换时的最小交换数，swap = 第 i 位交换时的最小交换数。
; 同序转移用原值比较，交叉转移看交换后是否仍递增，两者取较小值。

default rel

section .text

global minSwap
minSwap:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rdx
    mov     ebp, ecx
    cmp     ebp, 1
    jg      .go
    xor     eax, eax
    jmp     .ret
.go:
    xor     r14d, r14d
    mov     r15d, 1
    mov     ebx, 1
.loop:
    cmp     ebx, ebp
    jge     .done
    movsxd  rax, ebx
    mov     r10d, [r12 + rax*4]
    mov     r11d, [r13 + rax*4]
    mov     esi, [r12 + rax*4 - 4]
    mov     edi, [r13 + rax*4 - 4]
    mov     r8d, 0x3fffffff
    mov     r9d, r8d
    cmp     esi, r10d
    jge     .c2
    cmp     edi, r11d
    jge     .c2
    cmp     r14d, r8d
    jge     .c1b
    mov     r8d, r14d
.c1b:
    lea     eax, [r15 + 1]
    cmp     eax, r9d
    jge     .c2
    mov     r9d, eax
.c2:
    cmp     esi, r11d
    jge     .c3
    cmp     edi, r10d
    jge     .c3
    cmp     r15d, r8d
    jge     .c2b
    mov     r8d, r15d
.c2b:
    lea     eax, [r14 + 1]
    cmp     eax, r9d
    jge     .c3
    mov     r9d, eax
.c3:
    mov     r14d, r8d
    mov     r15d, r9d
    inc     ebx
    jmp     .loop
.done:
    mov     eax, r14d
    cmp     eax, r15d
    jle     .ret
    mov     eax, r15d
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret