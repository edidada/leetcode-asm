; LeetCode 2529. Maximum Count of Positive Integer and Negative Integer
; int maximumCount(int *nums, int numsSize)
; 统计正数和负数个数，返回较大者。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximumCount
maximumCount:
    xor     eax, eax                ; 正数个数
    xor     edx, edx                ; 负数个数
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    test    r8d, r8d
    jg      .positive
    jl      .negative
    jmp     .next
.positive:
    inc     eax
    jmp     .next
.negative:
    inc     edx
.next:
    inc     ecx
    jmp     .loop

.done:
    cmp     eax, edx
    cmovl   eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
