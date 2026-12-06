; LeetCode 2317. Maximum XOR After Operations
; int maximumXOR(int *nums, int numsSize)
; 所有元素的异或结果中，某一位为 1 当且仅当该位在奇数个元素中为 1。
; 通过操作可以调整每个元素的位，使得任意一个在原数组中出现过的位
; 都能被安排到异或结果中。因此答案就是所有元素的按位或。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximumXOR
maximumXOR:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    or      eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
