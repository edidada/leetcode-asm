; LeetCode 3034. Number of Subarrays That Match a Pattern I
; int countMatchingSubarrays(int *nums, int numsSize,
;                           int *pattern, int patternSize)
; 对每个长度为 patternSize + 1 的子数组，比较相邻差值的符号序列。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = pattern,
; ecx = patternSize, 返回值 eax

default rel

section .text
global countMatchingSubarrays
countMatchingSubarrays:
    mov     r10d, esi
    sub     r10d, ecx               ; 合法起点个数 = n - m
    mov     rsi, rdx                ; pattern
    xor     r8d, r8d                ; 答案
    xor     r9d, r9d                ; 起点 s

.outer:
    cmp     r9d, r10d
    jge     .done
    xor     r11d, r11d              ; k
.inner:
    cmp     r11d, ecx
    jge     .match
    lea     eax, [r9d + r11d]
    mov     edx, dword [rdi + rax*4]
    mov     eax, dword [rdi + rax*4 + 4]
    sub     eax, edx
    xor     edx, edx
    test    eax, eax
    setg    dl                      ; diff > 0
    setl    al                      ; diff < 0
    movzx   eax, al
    sub     edx, eax                ; 符号：-1 / 0 / 1
    cmp     edx, dword [rsi + r11*4]
    jne     .next_start
    inc     r11d
    jmp     .inner

.match:
    inc     r8d
.next_start:
    inc     r9d
    jmp     .outer
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
