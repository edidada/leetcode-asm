; LeetCode 3375. Minimum Operations to Make Array Values Equal to K
; int minOperationsK(int *nums, int numsSize, int k)
; 若存在小于 k 的元素则无解；否则答案为大于 k 的不同元素个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global minOperationsK
minOperationsK:
    xor     r8d, r8d                ; i

.check:
    cmp     r8d, esi
    jge     .count
    cmp     dword [rdi + r8*4], edx
    jl      .fail                   ; 存在小于 k 的元素
    inc     r8d
    jmp     .check

.count:
    xor     r9d, r9d                ; 不同且大于 k 的元素个数
    xor     r8d, r8d                ; i

.outer:
    cmp     r8d, esi
    jge     .done
    mov     r10d, dword [rdi + r8*4]
    cmp     r10d, edx
    jle     .next_i                 ; 不大于 k，跳过
    xor     r11d, r11d              ; 检查前面是否出现过

.inner:
    cmp     r11d, r8d
    jge     .new_value
    cmp     dword [rdi + r11*4], r10d
    je      .next_i
    inc     r11d
    jmp     .inner

.new_value:
    inc     r9d
.next_i:
    inc     r8d
    jmp     .outer

.done:
    mov     eax, r9d
    ret

.fail:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
