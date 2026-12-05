; LeetCode 2341. Maximum Number of Pairs in Array
; int *numberOfPairs(int *nums, int numsSize, int *returnSize)
; 统计每个值出现次数，出现次数 / 2 累加为对数，余数累加为剩余数。
; 结果写入静态数组，返回 [pairs, left]，returnSize = 2。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
pairs_counts:
    resd 101
pairs_result:
    resd 2

section .text
global numberOfPairs
numberOfPairs:
    lea     r8, [rel pairs_counts]
    xor     ecx, ecx

.zero:
    cmp     ecx, 101
    jge     .count
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count:
    xor     ecx, ecx
.count_loop:
    cmp     ecx, esi
    jge     .tally
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_loop

.tally:
    xor     r9d, r9d                ; pairs
    xor     r10d, r10d              ; leftover
    xor     ecx, ecx
.tally_loop:
    cmp     ecx, 101
    jge     .done
    mov     eax, dword [r8 + rcx*4]
    mov     r11d, eax
    shr     r11d, 1
    add     r9d, r11d
    and     eax, 1
    add     r10d, eax
    inc     ecx
    jmp     .tally_loop

.done:
    lea     r8, [rel pairs_result]
    mov     dword [r8], r9d
    mov     dword [r8 + 4], r10d
    mov     dword [rdx], 2
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
