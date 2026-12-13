; LeetCode 581. Shortest Unsorted Continuous Subarray
; int findUnsortedSubarray(int *nums, int numsSize)
; 正向维护当前最大值定位最右逆序点，反向维护当前最小值定位最左逆序点。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findUnsortedSubarray
findUnsortedSubarray:
    xor     eax, eax
    cmp     esi, 2
    jl      .ret
    mov     r8d, [rdi]
    mov     r9d, -1
    mov     ecx, 1
.fwd:
    cmp     ecx, esi
    jge     .fwdd
    mov     edx, [rdi + rcx*4]
    cmp     edx, r8d
    jl      .fwdhi
    mov     r8d, edx
    jmp     .fwdn
.fwdhi:
    mov     r9d, ecx
.fwdn:
    inc     ecx
    jmp     .fwd
.fwdd:
    movsxd  rcx, esi
    mov     r8d, [rdi + rcx*4 - 4]
    mov     r10d, -1
    lea     ecx, [rsi - 2]
.bwd:
    test    ecx, ecx
    js      .bwdd
    mov     edx, [rdi + rcx*4]
    cmp     edx, r8d
    jg      .bwdlo
    mov     r8d, edx
    jmp     .bwdn
.bwdlo:
    mov     r10d, ecx
.bwdn:
    dec     ecx
    jmp     .bwd
.bwdd:
    cmp     r9d, 0
    jl      .ret
    mov     eax, r9d
    sub     eax, r10d
    inc     eax
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
