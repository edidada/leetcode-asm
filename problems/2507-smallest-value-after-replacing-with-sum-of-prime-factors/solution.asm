; LeetCode 2507. Smallest Value After Replacing With Sum of Prime Factors
; int smallestValue(int n)
; 反复把 n 替换为它的质因数之和（按重数计），直到替换前后相等。
; 不动点只可能是质数或 4。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global smallestValue
smallestValue:
    mov     r10d, edi               ; current value

.outer:
    mov     r8d, r10d               ; x
    xor     r9d, r9d                ; factor sum
    mov     ecx, 2                  ; divisor
.factor:
    mov     edx, ecx
    imul    edx, ecx
    cmp     edx, r8d
    jg      .remainder
    mov     eax, r8d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .next_divisor
    mov     r8d, eax
    add     r9d, ecx
    jmp     .factor
.next_divisor:
    inc     ecx
    jmp     .factor
.remainder:
    cmp     r8d, 1
    jle     .have_sum
    add     r9d, r8d
.have_sum:
    cmp     r9d, r10d
    je      .done
    mov     r10d, r9d
    jmp     .outer

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
