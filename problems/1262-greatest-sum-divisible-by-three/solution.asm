; LeetCode 1262. Greatest Sum Divisible by Three
; int maxSumDivThree(int* nums, int numsSize)
;
; dp[r] = 当前「模 3 余 r」的最大和（哨兵表示不可达），用临时量保证同时更新。

section .text
global maxSumDivThree
maxSumDivThree:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r8d, 0                    ; dp0
    mov     r9d, -2000000000          ; dp1
    mov     r10d, -2000000000         ; dp2
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .d
    mov     r12d, r8d
    mov     r13d, r9d
    mov     ebx, r10d
    mov     r14d, [rdi + rcx*4]       ; x
    mov     eax, r14d
    xor     edx, edx
    mov     r11d, 3
    div     r11d                      ; edx = x % 3
    test    edx, edx
    jz      .m0
    cmp     edx, 1
    je      .m1

    ; m == 2: n0 = t1+x, n1 = t2+x, n2 = t0+x
    mov     eax, r13d
    add     eax, r14d
    cmp     eax, r8d
    jle     .m2a
    mov     r8d, eax
.m2a:
    mov     eax, ebx
    add     eax, r14d
    cmp     eax, r9d
    jle     .m2b
    mov     r9d, eax
.m2b:
    mov     eax, r12d
    add     eax, r14d
    cmp     eax, r10d
    jle     .n
    mov     r10d, eax
    jmp     .n

.m1:
    ; m == 1: n1 = t0+x, n2 = t1+x, n0 = t2+x
    mov     eax, r12d
    add     eax, r14d
    cmp     eax, r9d
    jle     .m1a
    mov     r9d, eax
.m1a:
    mov     eax, r13d
    add     eax, r14d
    cmp     eax, r10d
    jle     .m1b
    mov     r10d, eax
.m1b:
    mov     eax, ebx
    add     eax, r14d
    cmp     eax, r8d
    jle     .n
    mov     r8d, eax
    jmp     .n

.m0:
    mov     eax, r12d
    add     eax, r14d
    mov     r8d, eax
    mov     eax, r13d
    add     eax, r14d
    mov     r9d, eax
    mov     eax, ebx
    add     eax, r14d
    mov     r10d, eax
.n:
    inc     ecx
    jmp     .l
.d:
    mov     eax, r8d
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits