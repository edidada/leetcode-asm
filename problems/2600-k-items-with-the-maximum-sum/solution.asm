; LeetCode 2600. K Items With the Maximum Sum
; int kItemsWithMaximumSum(int numOnes, int numZeros, int numNegOnes, int k)
; 优先取 1，其次取 0，最后取 -1。
;
; System V AMD64 ABI: edi = numOnes, esi = numZeros, edx = numNegOnes, ecx = k

default rel

section .text
global kItemsWithMaximumSum
kItemsWithMaximumSum:
    mov     eax, ecx                ; 还需选取的个数
    xor     r8d, r8d                ; sum = 0

    cmp     eax, edi
    jle     .all_ones
    add     r8d, edi                ; 取完所有 1
    sub     eax, edi
    jmp     .take_zeros

.all_ones:
    add     r8d, eax
    jmp     .done

.take_zeros:
    cmp     eax, esi
    jle     .done                   ; 0 不改变和
    sub     eax, esi
    sub     r8d, eax                ; 剩余的都用 -1

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
