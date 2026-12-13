; LeetCode 561. Array Partition
; int arrayPairSum(int *nums, int numsSize)
;
; 排序后取偶数下标之和（贪心配对相邻元素损失最小）。

default rel

extern qsort

section .text

cmp561:
    mov     eax, [rdi]
    sub     eax, [rsi]
    ret

global arrayPairSum
arrayPairSum:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 16

    mov     r12, rdi
    mov     r13d, esi

    mov     rdi, r12
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp561]
    call    qsort wrt ..plt

    xor     eax, eax
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .done
    movsxd  rdx, ecx
    add     eax, [r12 + rdx*4]
    add     ecx, 2
    jmp     .sum
.done:
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret