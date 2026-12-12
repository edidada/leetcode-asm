; LeetCode 1031. Maximum Sum of Two Non-Overlapping Subarrays
; int maxSumTwoNoOverlap(int* nums, int numsSize, int firstLen, int secondLen)
;
; 前缀和 + 左右最大窗口。分别考虑「firstLen 在左、secondLen 在右」和反过来：
; pre[i] 是前缀 [0..i] 内长 L 窗口的最大和，suf[i] 是后缀 [i..n) 内同理。

section .bss
align 4
ms_P:    resd 1024
ms_preL: resd 1024
ms_sufL: resd 1024
ms_preM: resd 1024
ms_sufM: resd 1024

section .text
; build_pre(esi=n, edx=len, rcx=out)
build_pre:
    push    rbx
    push    r14
    lea     r14, [rel ms_P]
    xor     r8d, r8d
    mov     ebx, -2000000000
.l:
    cmp     r8d, edx
    jl      .st
    movsxd  r9, r8d
    mov     eax, [r14 + r9*4]
    mov     r10d, r8d
    sub     r10d, edx
    movsxd  r10, r10d
    mov     r11d, [r14 + r10*4]
    sub     eax, r11d
    cmp     eax, ebx
    jle     .n1
    mov     ebx, eax
.n1:
.st:
    mov     [rcx + r8*4], ebx
    inc     r8d
    cmp     r8d, esi
    jle     .l
    pop     r14
    pop     rbx
    ret

; build_suf(esi=n, edx=len, rcx=out)
build_suf:
    push    rbx
    push    r14
    lea     r14, [rel ms_P]
    mov     r8d, esi
    mov     ebx, -2000000000
.l:
    test    r8d, r8d
    js      .d
    mov     eax, esi
    sub     eax, edx
    cmp     r8d, eax
    jg      .st
    movsxd  r9, r8d
    mov     eax, [r14 + r9*4]
    mov     r10d, r8d
    add     r10d, edx
    movsxd  r10, r10d
    mov     r11d, [r14 + r10*4]
    sub     r11d, eax
    cmp     r11d, ebx
    jle     .n1
    mov     ebx, r11d
.n1:
.st:
    mov     [rcx + r9*4], ebx
    dec     r8d
    jmp     .l
.d:
    pop     r14
    pop     rbx
    ret

global maxSumTwoNoOverlap
maxSumTwoNoOverlap:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    mov     r14d, ecx
    lea     r15, [rel ms_P]
    mov     dword [r15], 0
    mov     ecx, 1
.p:
    cmp     ecx, r12d
    jg      .pd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4 - 4]
    mov     r8d, [r15 + rax*4 - 4]
    add     edx, r8d
    mov     [r15 + rax*4], edx
    inc     ecx
    jmp     .p
.pd:
    mov     esi, r12d
    mov     edx, r13d
    lea     rcx, [rel ms_preL]
    call    build_pre
    mov     esi, r12d
    mov     edx, r13d
    lea     rcx, [rel ms_sufL]
    call    build_suf
    mov     esi, r12d
    mov     edx, r14d
    lea     rcx, [rel ms_preM]
    call    build_pre
    mov     esi, r12d
    mov     edx, r14d
    lea     rcx, [rel ms_sufM]
    call    build_suf

    mov     ebp, -2000000000
    xor     r8d, r8d
    lea     r10, [rel ms_preL]
    lea     r11, [rel ms_sufM]
.m1:
    mov     eax, r12d
    dec     eax
    cmp     r8d, eax
    jg      .m1d
    movsxd  rax, r8d
    mov     ecx, [r10 + rax*4]
    mov     edx, [r11 + rax*4]
    add     ecx, edx
    cmp     ecx, ebp
    jle     .m1n
    mov     ebp, ecx
.m1n:
    inc     r8d
    jmp     .m1
.m1d:
    xor     r8d, r8d
    lea     r10, [rel ms_preM]
    lea     r11, [rel ms_sufL]
.m2:
    mov     eax, r12d
    dec     eax
    cmp     r8d, eax
    jg      .m2d
    movsxd  rax, r8d
    mov     ecx, [r10 + rax*4]
    mov     edx, [r11 + rax*4]
    add     ecx, edx
    cmp     ecx, ebp
    jle     .m2n
    mov     ebp, ecx
.m2n:
    inc     r8d
    jmp     .m2
.m2d:
    mov     eax, ebp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits