; LeetCode 2778. Sum of Squares of Special Elements
; int sumOfSquares(int *nums, int numsSize)
; 对 1-based 下标 i，若 numsSize % i == 0，则把 nums[i-1]^2 累加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global sumOfSquares
sumOfSquares:
    xor     r8d, r8d                ; 平方和
    mov     ecx, 1                  ; i（1-based）

.loop:
    cmp     ecx, esi
    jg      .done
    mov     eax, esi
    xor     edx, edx
    div     ecx                     ; edx = numsSize % i
    test    edx, edx
    jnz     .skip
    mov     r9d, dword [rdi + rcx*4 - 4]
    imul    r9d, r9d
    add     r8d, r9d
.skip:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
