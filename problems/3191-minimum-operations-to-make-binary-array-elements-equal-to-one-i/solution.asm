; LeetCode 3191. Minimum Operations to Make Binary Array Elements Equal to One I
; int minOperations(int *nums, int numsSize)
; 从左到右贪心：遇到 0 就翻转以它为起点的连续 3 个元素。
; 最后若尾部仍有 0，则无法完成，返回 -1。

default rel

section .text
global minOperations
minOperations:
    xor     eax, eax                ; 操作次数
    cmp     esi, 3
    jl      .check
    xor     ecx, ecx
.loop:
    mov     edx, esi
    sub     edx, 3
    cmp     ecx, edx
    jg      .check
    cmp     dword [rdi + rcx * 4], 0
    jne     .next
    xor     dword [rdi + rcx * 4], 1
    xor     dword [rdi + rcx * 4 + 4], 1
    xor     dword [rdi + rcx * 4 + 8], 1
    inc     eax
.next:
    inc     ecx
    jmp     .loop
.check:
    xor     ecx, ecx
.chk:
    cmp     ecx, esi
    jge     .ok
    cmp     dword [rdi + rcx * 4], 1
    jne     .fail
    inc     ecx
    jmp     .chk
.fail:
    mov     eax, -1
.ok:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
