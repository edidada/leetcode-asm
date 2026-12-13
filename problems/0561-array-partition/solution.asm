; LeetCode 561. Array Partition
; int arrayPairSum(int *nums, int numsSize)
;
; 升序排序后取偶数下标的元素之和即为最大配对和。

default rel

section .text

extern qsort

global arrayPairSum
arrayPairSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jle     .zero
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, 4
    lea     rcx, [cmp561]
    call    qsort wrt ..plt
    xor     eax, eax
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .done
    add     eax, [r12 + rcx*4]
    add     ecx, 2
    jmp     .loop
.done:
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

cmp561:
    mov     eax, [rdi]
    cmp     eax, [rsi]
    jl      .l
    jg      .gt
    xor     eax, eax
    ret
.l:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret
