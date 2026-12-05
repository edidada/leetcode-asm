; LeetCode 3595. Once Twice
; int *onceTwice(int *nums, int numsSize, int *returnSize)
; 统计每个值的出现次数，返回 [恰好出现一次的元素个数, 恰好出现两次的元素个数]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
once_twice_counts:
    resd 1001
once_twice_result:
    resd 2

section .text
global onceTwice
onceTwice:
    lea     r8, [rel once_twice_counts]
    mov     r9, rdi                 ; nums
    mov     rdi, r8
    xor     eax, eax
    mov     ecx, 1001
    rep     stosd

    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .tally
    mov     eax, dword [r9 + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.tally:
    xor     ecx, ecx
    xor     r10d, r10d              ; once = 0
    xor     r11d, r11d              ; twice = 0
.tally_loop:
    cmp     ecx, 1001
    jge     .done
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, 1
    jne     .not_once
    inc     r10d
    jmp     .next
.not_once:
    cmp     eax, 2
    jne     .next
    inc     r11d
.next:
    inc     ecx
    jmp     .tally_loop

.done:
    lea     r8, [rel once_twice_result]
    mov     dword [r8], r10d
    mov     dword [r8 + 4], r11d
    mov     dword [rdx], 2
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
