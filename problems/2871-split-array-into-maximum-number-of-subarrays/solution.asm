; LeetCode 2871. Split Array Into Maximum Number of Subarrays
; int maxSubarrays(int* nums, int numsSize)
;
default rel

section .text
global maxSubarrays
maxSubarrays:
    mov     r8d, -1                 ; 当前段的按位与
    xor     r9d, r9d                ; 段数
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .ld
    movsxd  rax, ecx
    and     r8d, [rdi + rax*4]
    jnz     .nx
    inc     r9d
    mov     r8d, -1
.nx:
    inc     ecx
    jmp     .l
.ld:
    mov     eax, r9d
    test    eax, eax
    jnz     .r
    mov     eax, 1
.r:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
