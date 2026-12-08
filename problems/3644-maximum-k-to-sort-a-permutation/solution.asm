; LeetCode 3644. Maximum K to Sort a Permutation
; int sortPermutation(int *nums, int numsSize)
; 只有错位的元素必须参与交换。若 k 合法，则每个错位值都要与某个元素交换，
; 因此 k 的每一位都必须出现在所有错位值中，最大 k 就是所有错位值的按位与。
; 数组已有序时返回 0。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global sortPermutation
sortPermutation:
    mov     eax, -1
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, [rdi + rcx*4]
    cmp     edx, ecx
    je      .next
    and     eax, edx
.next:
    inc     ecx
    jmp     .loop
.done:
    test    eax, eax
    jns     .ret
    xor     eax, eax
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
