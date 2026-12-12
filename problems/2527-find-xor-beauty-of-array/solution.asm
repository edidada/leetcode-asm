; LeetCode 2527. Find Xor-Beauty of Array
; int xorBeauty(int* nums, int numsSize)
;
; (i|j)&k 的异或结果等于所有元素的异或：每个元素在与自身配对的项里出现奇数次。

section .text
global xorBeauty
xorBeauty:
    xor     eax, eax
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .ld
    movsxd  rdx, ecx
    xor     eax, [rdi + rdx*4]
    inc     ecx
    jmp     .l
.ld:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
