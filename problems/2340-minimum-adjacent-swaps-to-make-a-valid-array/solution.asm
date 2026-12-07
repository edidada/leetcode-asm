; LeetCode 2340. Minimum Adjacent Swaps to Make a Valid Array
; int minimumSwaps(int *nums, int numsSize)
; 有效数组要求最小值在最左、最大值在最右。
; 记录最左的最小值下标 i 和最右的最大值下标 j：
;   i < j  -> 需要 i + (n - 1 - j) 次交换
;   i > j  -> 两者交换路径重叠一次，再减 1
;   i == j -> 数组已经有效（单元素或全部相等）
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minimumSwaps
minimumSwaps:
    mov     eax, [rdi]              ; current minimum
    mov     ecx, [rdi]              ; current maximum
    xor     edx, edx                ; index of leftmost minimum
    xor     r8d, r8d                ; index of rightmost maximum
    xor     r9d, r9d                ; scan index
.loop:
    cmp     r9d, esi
    jge     .done
    mov     r10d, [rdi + r9*4]
    cmp     r10d, eax
    jge     .check_max
    mov     eax, r10d
    mov     edx, r9d
.check_max:
    cmp     r10d, ecx
    jl      .next
    mov     ecx, r10d
    mov     r8d, r9d
.next:
    inc     r9d
    jmp     .loop
.done:
    cmp     edx, r8d
    je      .already
    lea     eax, [rsi - 1]
    sub     eax, r8d                ; n - 1 - j
    add     eax, edx                ; + i
    cmp     edx, r8d
    jle     .ret
    dec     eax                     ; overlapping swap
.ret:
    ret
.already:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
