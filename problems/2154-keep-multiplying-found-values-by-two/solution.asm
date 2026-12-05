; LeetCode 2154. Keep Multiplying Found Values by Two
; int findFinalValue(int *nums, int numsSize, int original)
; 用布尔集合记录出现过的数，然后只要 original 还在集合中就不断乘 2。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = original

default rel

section .bss
multiply_set:
    resb 1001

section .text
global findFinalValue
findFinalValue:
    lea     r8, [rel multiply_set]
    xor     ecx, ecx
.zero:
    cmp     ecx, 1001
    jge     .fill
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.fill:
    xor     ecx, ecx
.fill_loop:
    cmp     ecx, esi
    jge     .multiply
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, 1000
    jg      .fill_next
    cmp     eax, 0
    jl      .fill_next
    mov     byte [r8 + rax], 1
.fill_next:
    inc     ecx
    jmp     .fill_loop

.multiply:
    mov     eax, edx                ; 当前值
.mult_loop:
    test    eax, eax
    jz      .done
    cmp     eax, 1000
    jg      .done
    cmp     byte [r8 + rax], 0
    je      .done
    add     eax, eax
    jmp     .mult_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
