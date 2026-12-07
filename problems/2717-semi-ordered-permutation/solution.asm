; LeetCode 2717. Semi-Ordered Permutation
; int semiOrderedPermutation(int *nums, int numsSize)
; 找到 1 和 n 的位置。若 1 在 n 左侧，需要移动次数为 pos1 + (n-1-posn)；
; 否则两者交换时会少一次。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global semiOrderedPermutation
semiOrderedPermutation:
    cmp     esi, 1
    jle     .zero
    xor     r8d, r8d                ; pos of 1
    xor     r9d, r9d                ; pos of n
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .compute
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, 1
    jne     .not_one
    mov     r8d, ecx
.not_one:
    cmp     eax, esi
    jne     .next
    mov     r9d, ecx
.next:
    inc     ecx
    jmp     .loop
.compute:
    mov     eax, esi
    dec     eax
    sub     eax, r9d                ; n-1-posn
    add     eax, r8d                ; + pos1
    cmp     r8d, r9d
    jl      .done
    dec     eax
.done:
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
