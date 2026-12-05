; LeetCode 2089. Find Target Indices After Sorting Array
; int *targetIndices(int *nums, int numsSize, int target, int *returnSize)
; 统计小于 target 和等于 target 的元素个数，排序后目标下标就是一段连续区间。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target, rcx = returnSize

default rel

section .bss
align 4
target_indices_result:
    resd 1000

section .text
global targetIndices
targetIndices:
    mov     r11, rcx                ; returnSize 指针
    mov     r8d, edx                ; target
    xor     ecx, ecx                ; less count
    xor     edx, edx                ; equal count
    xor     eax, eax                ; i = 0

.count:
    cmp     eax, esi
    jge     .fill
    mov     r9d, dword [rdi + rax*4]
    cmp     r9d, r8d
    jl      .inc_less
    jg      .next
    inc     edx
    jmp     .next

.inc_less:
    inc     ecx

.next:
    inc     eax
    jmp     .count

.fill:
    lea     r10, [rel target_indices_result]
    xor     eax, eax                ; j = 0

.fill_loop:
    cmp     eax, edx
    jge     .done
    mov     r9d, ecx
    add     r9d, eax                ; less + j
    mov     dword [r10 + rax*4], r9d
    inc     eax
    jmp     .fill_loop

.done:
    mov     dword [r11], edx
    mov     rax, r10
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
