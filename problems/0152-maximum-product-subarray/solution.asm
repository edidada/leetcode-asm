; LeetCode 152. Maximum Product Subarray
; int maxProductSub(int *nums, int numsSize)
;
; 维护以当前位置结尾的最大/最小乘积；遇到负数先交换两者再更新。

default rel

section .text

global maxProductSub
maxProductSub:
    mov     eax, [rdi]
    mov     r8d, eax
    mov     r9d, eax
    mov     r10d, 1
.l:
    cmp     r10d, esi
    jge     .d
    mov     ecx, [rdi + r10*4]
    cmp     ecx, 0
    jge     .noswap
    xchg    r8d, r9d
.noswap:
    mov     edx, r8d
    imul    edx, ecx
    cmp     edx, ecx
    jge     .m1
    mov     edx, ecx
.m1:
    mov     r8d, edx
    mov     edx, r9d
    imul    edx, ecx
    cmp     edx, ecx
    jle     .m2
    mov     edx, ecx
.m2:
    mov     r9d, edx
    cmp     r8d, eax
    jle     .nx
    mov     eax, r8d
.nx:
    inc     r10d
    jmp     .l
.d:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits