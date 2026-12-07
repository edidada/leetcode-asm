; LeetCode 300. Longest Increasing Subsequence
; int lengthOfLIS(int *nums, int numsSize)
; 贪心 + 二分维护 tails。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .bss
align 8
li_tails:
    resd 2501

section .text
global lengthOfLIS
lengthOfLIS:
    lea     r8, [rel li_tails]
    xor     r9d, r9d
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx * 4]
    xor     r10d, r10d
    mov     r11d, r9d
.search:
    cmp     r10d, r11d
    jge     .place
    mov     eax, r10d
    add     eax, r11d
    shr     eax, 1
    cmp     dword [r8 + rax * 4], edx
    jge     .shrink
    mov     r10d, eax
    inc     r10d
    jmp     .search
.shrink:
    mov     r11d, eax
    jmp     .search
.place:
    mov     dword [r8 + r10 * 4], edx
    cmp     r10d, r9d
    jne     .next
    inc     r9d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
