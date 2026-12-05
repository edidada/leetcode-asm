; LeetCode 1413. Minimum Value to Get Positive Step by Step Sum
; int minStartValue(int *nums, int numsSize)
; 维护前缀和及其最小值，答案 = 1 - 最小前缀和（最小前缀和 <= 0，故答案 >= 1）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minStartValue
minStartValue:
    xor     eax, eax                ; prefix sum
    xor     ecx, ecx                ; minimum prefix sum
    xor     edx, edx                ; i

.loop:
    cmp     edx, esi
    jge     .done
    add     eax, dword [rdi + rdx*4]
    cmp     eax, ecx
    jge     .skip
    mov     ecx, eax
.skip:
    inc     edx
    jmp     .loop

.done:
    mov     eax, 1
    sub     eax, ecx                ; 1 - minPrefix
    cmp     eax, 1
    jge     .fin
    mov     eax, 1
.fin:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
