; LeetCode 2444. Count Subarrays With Fixed Bounds
; long long countSubarrays(int* nums, int numsSize, int minK, int maxK)
;
; 记录最近一个越界下标 bad、最近一次出现 minK/maxK 的下标。
; 以 i 结尾的合法子数组个数 = min(lastMin, lastMax) - bad。

section .bss
n44:  resd 1
mn44: resd 1
mx44: resd 1

section .text
global countSubarrays
countSubarrays:
    push    rbx
    push    r12
    mov     [rel n44], esi
    mov     [rel mn44], edx
    mov     [rel mx44], ecx
    mov     rbx, rdi
    xor     r12, r12                ; ans（64 位）
    mov     r8d, -1                 ; bad
    mov     r9d, -1                 ; lastMin
    mov     r10d, -1                ; lastMax
    xor     r11d, r11d              ; i
.l:
    cmp     r11d, [rel n44]
    jge     .ld
    movsxd  rax, r11d
    mov     esi, [rbx + rax*4]      ; v
    cmp     esi, [rel mn44]
    jl      .bad
    cmp     esi, [rel mx44]
    jg      .bad
    cmp     esi, [rel mn44]
    jne     .no1
    mov     r9d, r11d
.no1:
    cmp     esi, [rel mx44]
    jne     .no2
    mov     r10d, r11d
.no2:
    mov     eax, r9d
    cmp     r10d, eax
    jge     .m2
    mov     eax, r10d
.m2:
    sub     eax, r8d                ; m - bad
    jle     .nx
    movsxd  rax, eax
    add     r12, rax
    jmp     .nx
.bad:
    mov     r8d, r11d
.nx:
    inc     r11d
    jmp     .l
.ld:
    mov     rax, r12
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
