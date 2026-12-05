; LeetCode 2733. Neither Minimum nor Maximum
; int findNonMinOrMax(int *nums, int numsSize)
; 长度小于 3 时不存在这样的数，返回 -1；否则取前三个数的中位数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findNonMinOrMax
findNonMinOrMax:
    cmp     esi, 3
    jl      .none

    mov     eax, dword [rdi]
    mov     ecx, dword [rdi + 4]
    mov     edx, dword [rdi + 8]

    mov     r8d, eax                ; 最大值
    cmp     ecx, r8d
    cmovg   r8d, ecx
    cmp     edx, r8d
    cmovg   r8d, edx

    mov     r9d, eax                ; 最小值
    cmp     ecx, r9d
    cmovl   r9d, ecx
    cmp     edx, r9d
    cmovl   r9d, edx

    add     eax, ecx
    add     eax, edx
    sub     eax, r8d
    sub     eax, r9d                ; 中位数 = 三数之和 - 最大 - 最小
    ret

.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
