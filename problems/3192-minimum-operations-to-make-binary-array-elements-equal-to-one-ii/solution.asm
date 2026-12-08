; LeetCode 3192. Minimum Operations to Make Binary Array Elements Equal to One II
; int minOperations(int *nums, int numsSize)
; 操作是翻转一个后缀。从左到右维护当前翻转次数的奇偶性：
; 若当前元素的有效值不是 1，就再翻转一次后缀。

default rel

section .text
global minOperations
minOperations:
    xor     eax, eax                ; 操作次数
    xor     ecx, ecx                ; 当前后缀翻转奇偶性
    xor     edx, edx                ; 下标
.loop:
    cmp     edx, esi
    jge     .done
    mov     r8d, dword [rdi + rdx * 4]
    xor     r8d, ecx
    test    r8d, r8d
    jnz     .next
    xor     ecx, 1
    inc     eax
.next:
    inc     edx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
