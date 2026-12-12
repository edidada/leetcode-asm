; LeetCode 2826. Sorting Three Groups
; int minimumOperations(int* nums, int numsSize)
;
; 只含 1/2/3，最少删除数 = n - 最长非降子序列长度。

section .bss
d2826: resd 4

section .text
global minimumOperations
minimumOperations:
    mov     dword [rel d2826], 0
    mov     dword [rel d2826 + 4], 0
    mov     dword [rel d2826 + 8], 0
    mov     dword [rel d2826 + 12], 0
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .ld
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]      ; x
    ; best = max(dp[1..x]) + 1
    xor     r8d, r8d
    cmp     edx, 1
    jl      .skipv
    lea     r9, [rel d2826]
    mov     r10d, [r9 + 4]
    cmp     r10d, r8d
    jle     .v2
    mov     r8d, r10d
.v2:
    cmp     edx, 2
    jl      .skipv
    mov     r10d, [r9 + 8]
    cmp     r10d, r8d
    jle     .v3
    mov     r8d, r10d
.v3:
    cmp     edx, 3
    jl      .skipv
    mov     r10d, [r9 + 12]
    cmp     r10d, r8d
    jle     .skipv
    mov     r8d, r10d
.skipv:
    inc     r8d                     ; 接上自己
    movsxd  rdx, edx
    lea     r9, [rel d2826]
    cmp     r8d, [r9 + rdx*4]
    jle     .nx
    mov     [r9 + rdx*4], r8d
.nx:
    inc     ecx
    jmp     .l
.ld:
    lea     r9, [rel d2826]
    mov     eax, [r9 + 4]
    mov     edx, [r9 + 8]
    cmp     edx, eax
    jle     .m1
    mov     eax, edx
.m1:
    mov     edx, [r9 + 12]
    cmp     edx, eax
    jle     .m2
    mov     eax, edx
.m2:
    mov     edx, esi
    sub     edx, eax
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
