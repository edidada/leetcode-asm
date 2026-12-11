; LeetCode 2829. Determine the Minimum Sum of a k-avoiding Array
; int minimumSum(int n, int k)

section .text
global minimumSum
minimumSum:
    mov     r10d, esi               ; k
    mov     eax, r10d
    sar     eax, 1                  ; half
    cmp     edi, eax
    jg      .big
    mov     eax, edi
    mov     ecx, eax
    inc     ecx
    imul    eax, ecx
    sar     eax, 1
    ret
.big:
    mov     r8d, eax                ; half
    mov     ecx, r8d
    inc     ecx
    mov     eax, r8d
    imul    eax, ecx
    sar     eax, 1                  ; base
    mov     ecx, edi
    sub     ecx, r8d                ; m
    lea     r9d, [r10d + r10d]
    add     r9d, ecx
    dec     r9d
    imul    ecx, r9d
    sar     ecx, 1
    add     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
