; LeetCode 3783. Mirror Distance of an Integer
; int mirrorDistance(int n)
; 反转十进制数位后求绝对差。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global mirrorDistance
mirrorDistance:
    movsxd  r10, edi                ; 原始值
    xor     r8d, r8d                ; 反转值
    mov     eax, edi
.rev:
    test    eax, eax
    jz      .rev_done
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    imul    r8d, r8d, 10
    add     r8d, edx
    jmp     .rev
.rev_done:
    mov     eax, r10d
    sub     eax, r8d
    mov     ecx, eax
    sar     ecx, 31
    xor     eax, ecx
    sub     eax, ecx                ; abs(n - reverse)
    ret

section .note.GNU-stack noalloc noexec nowrite progbits