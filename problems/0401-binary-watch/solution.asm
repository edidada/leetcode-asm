; LeetCode 401. Binary Watch
; char **readBinaryWatch(int turnedOn, int *returnSize)
; 枚举 12×60 种时刻，统计小时与分钟的二进制 1 的个数之和。
;
; System V AMD64 ABI: edi = turnedOn, rsi = returnSize, 返回值 rax

default rel

section .text
global readBinaryWatch
readBinaryWatch:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r15, rsi
    mov     r14d, edi
    lea     r13, [rel arr401]
    xor     r12d, r12d
    xor     ebx, ebx
.h:
    cmp     ebx, 12
    jge     .hdone
    mov     eax, ebx
    xor     r8d, r8d
.hpc:
    test    eax, eax
    jz      .hpcd
    mov     edx, eax
    and     edx, 1
    add     r8d, edx
    shr     eax, 1
    jmp     .hpc
.hpcd:
    xor     ebp, ebp
.m:
    cmp     ebp, 60
    jge     .mdone
    mov     eax, ebp
    xor     r9d, r9d
.mpc:
    test    eax, eax
    jz      .mpcd
    mov     edx, eax
    and     edx, 1
    add     r9d, edx
    shr     eax, 1
    jmp     .mpc
.mpcd:
    mov     eax, r8d
    add     eax, r9d
    cmp     eax, r14d
    jne     .mnext
    mov     rax, r12
    shl     rax, 3
    lea     r11, [rel buf401]
    add     r11, rax
    mov     r10, r11
    mov     eax, ebx
    xor     edx, edx
    mov     esi, 10
    div     esi
    test    eax, eax
    jz      .h1
    add     al, 48
    mov     [r10], al
    inc     r10
.h1:
    mov     al, dl
    add     al, 48
    mov     [r10], al
    inc     r10
    mov     byte [r10], 58
    inc     r10
    mov     eax, ebp
    xor     edx, edx
    mov     esi, 10
    div     esi
    add     al, 48
    mov     [r10], al
    inc     r10
    mov     al, dl
    add     al, 48
    mov     [r10], al
    inc     r10
    mov     byte [r10], 0
    mov     [r13 + r12*8], r11
    inc     r12d
.mnext:
    inc     ebp
    jmp     .m
.mdone:
    inc     ebx
    jmp     .h
.hdone:
    mov     [r15], r12d
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
buf401: resb 16*8
arr401: resq 16

section .note.GNU-stack noalloc noexec nowrite progbits