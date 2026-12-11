; LeetCode 2915. Length of the Longest Subsequence That Sums to Target
; int lengthOfLongestSubsequence(int* nums, int numsSize, int target)
;
default rel

section .bss
align 4
dp9c:   resd 1024

section .text
global lengthOfLongestSubsequence
lengthOfLongestSubsequence:
    lea     r8, [rel dp9c]
    xor     ecx, ecx
.z:
    cmp     ecx, 1024
    jge     .zd
    mov     dword [r8 + rcx*4], -1
    inc     ecx
    jmp     .z
.zd:
    mov     dword [r8], 0
    xor     r9d, r9d
.ol:
    cmp     r9d, esi
    jge     .old
    movsxd  rax, r9d
    mov     r10d, [rdi + rax*4]
    mov     ecx, edx
.sl:
    cmp     ecx, r10d
    jl      .sld
    mov     eax, ecx
    sub     eax, r10d
    movsxd  rax, eax
    mov     r11d, [r8 + rax*4]
    cmp     r11d, 0
    jl      .sn
    inc     r11d
    movsxd  rax, ecx
    cmp     r11d, [r8 + rax*4]
    jle     .sn
    mov     [r8 + rax*4], r11d
.sn:
    dec     ecx
    jmp     .sl
.sld:
    inc     r9d
    jmp     .ol
.old:
    movsxd  rdx, edx
    mov     eax, [r8 + rdx*4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
