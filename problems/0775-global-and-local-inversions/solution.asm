; LeetCode 775. Global and Local Inversions
; bool isIdealPermutation(int *nums, int numsSize)
;
; 全局逆序 ≥ 局部逆序。两者相等当且仅当不存在距离 ≥ 2 的逆序，
; 对排列来说等价于每个元素与下标的偏移不超过 1。

default rel
section .text
global isIdealPermutation
isIdealPermutation:
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .yes
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    sub     edx, ecx
    cmp     edx, 1
    jg      .no
    cmp     edx, -1
    jl      .no
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits