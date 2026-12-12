; LeetCode 3702. Longest Subsequence With Non-Zero Bitwise XOR
; int longestSubsequence(int *nums, int numsSize)
; 全是 0 -> 0；整体异或非 0 -> n；整体异或为 0 -> 去掉一个非零元素得 n-1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global longestSubsequence
longestSubsequence:
    xor     r8d, r8d                ; 整体异或
    xor     r9d, r9d                ; 非零元素个数
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .check
    mov     eax, dword [rdi + rcx*4]
    xor     r8d, eax
    test    eax, eax
    jz      .next
    inc     r9d
.next:
    inc     ecx
    jmp     .loop
.check:
    xor     eax, eax
    test    r9d, r9d                ; 全 0
    jz      .done
    test    r8d, r8d
    jnz     .whole
    mov     eax, esi
    dec     eax                     ; n - 1
    jmp     .done
.whole:
    mov     eax, esi
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
