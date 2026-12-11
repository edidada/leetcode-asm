; LeetCode 2834. Find the Minimum Possible Sum of a Beautiful Array
; int minimumPossibleSum(int n, int target)

section .text
global minimumPossibleSum
minimumPossibleSum:
    mov     r10d, esi               ; target
    mov     eax, r10d
    sar     eax, 1                  ; half = target/2
    cmp     edi, eax
    jg      .big
    mov     eax, edi
    mov     ecx, eax
    inc     ecx
    imul    eax, ecx
    sar     eax, 1
    jmp     .mod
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
.mod:
    mov     ecx, 1000000007
    xor     edx, edx
    movsxd  rax, eax
    div     rcx
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
