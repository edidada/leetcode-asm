; LeetCode 1477. Find Two Non-overlapping Sub-arrays Each With Target Sum
; int minSumOfLengths(int* arr, int arrSize, int target)
;
; 滑动窗口求每个右端点之前出现过的"和等于 target 的最短长度"，
; 每遇到一个窗口就用 best[l-1] 拼出答案。

section .bss
best77: resd 100005

section .text
global minSumOfLengths
minSumOfLengths:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    lea     r14, [rel best77]
    mov     r15d, 1000000000         ; 答案
    xor     r8d, r8d                 ; l
    xor     r9d, r9d                 ; 窗口和
    xor     ecx, ecx                 ; r
.l:
    cmp     ecx, r12d
    jge     .dn
    movsxd  rax, ecx
    add     r9d, [rbx + rax*4]
.sw:
    cmp     r9d, r13d
    jle     .swd
    movsxd  rax, r8d
    sub     r9d, [rbx + rax*4]
    inc     r8d
    jmp     .sw
.swd:
    mov     esi, 1000000000
    test    ecx, ecx
    jz      .nb
    mov     eax, ecx
    dec     eax
    movsxd  rax, eax
    mov     esi, [r14 + rax*4]
.nb:
    cmp     r9d, r13d
    jne     .store
    mov     edi, ecx
    sub     edi, r8d
    inc     edi                      ; 窗口长度
    test    r8d, r8d
    jz      .nocand
    mov     eax, r8d
    dec     eax
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    cmp     eax, 1000000000
    jge     .nocand
    add     eax, edi
    cmp     eax, r15d
    jge     .nocand
    mov     r15d, eax
.nocand:
    cmp     edi, esi
    jge     .store
    mov     esi, edi
.store:
    movsxd  rax, ecx
    mov     [r14 + rax*4], esi
    inc     ecx
    jmp     .l
.dn:
    mov     eax, r15d
    cmp     eax, 1000000000
    jl      .ret
    mov     eax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
