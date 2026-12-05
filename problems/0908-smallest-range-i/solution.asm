; LeetCode 908. Smallest Range I
; int smallestRangeI(int *nums, int numsSize, int k)
; 答案为 max(0, (max - min) - 2 * k)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global smallestRangeI
smallestRangeI:
    mov     eax, dword [rdi]        ; min
    mov     ecx, eax                ; max
    mov     r8d, 1

.loop:
    cmp     r8d, esi
    jge     .compute
    mov     r9d, dword [rdi + r8*4]
    cmp     r9d, eax
    cmovl   eax, r9d
    cmp     r9d, ecx
    cmovg   ecx, r9d
    inc     r8d
    jmp     .loop

.compute:
    sub     ecx, eax
    add     edx, edx
    sub     ecx, edx
    mov     eax, ecx
    test    eax, eax
    jge     .done
    xor     eax, eax
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
