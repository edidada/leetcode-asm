; LeetCode 1608. Special Array With X Elements Greater Than or Equal X
; int specialArray(int *nums, int numsSize)
; 枚举 x = 0..n，统计大于等于 x 的元素个数，若恰好等于 x 则返回 x。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global specialArray
specialArray:
    xor     ecx, ecx                ; x
.outer:
    cmp     ecx, esi
    jg      .none
    xor     eax, eax                ; count
    xor     edx, edx                ; i
.inner:
    cmp     edx, esi
    jge     .check
    cmp     dword [rdi + rdx*4], ecx
    jl      .skip
    inc     eax
.skip:
    inc     edx
    jmp     .inner
.check:
    cmp     eax, ecx
    je      .found
    inc     ecx
    jmp     .outer
.found:
    mov     eax, ecx
    ret
.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
