; LeetCode 2917. Find the K-or of an Array
; int findKOr(int* nums, int numsSize, int k)
;
default rel

section .text
global findKOr
findKOr:
    xor     r8d, r8d
    xor     ecx, ecx
.bl:
    cmp     ecx, 31
    jge     .bld
    xor     r9d, r9d
    xor     r10d, r10d
.il:
    cmp     r10d, esi
    jge     .ild
    movsxd  rax, r10d
    mov     eax, [rdi + rax*4]
    bt      eax, ecx
    jnc     .in
    inc     r9d
.in:
    inc     r10d
    jmp     .il
.ild:
    cmp     r9d, edx
    jl      .bn
    mov     eax, 1
    shl     eax, cl
    or      r8d, eax
.bn:
    inc     ecx
    jmp     .bl
.bld:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
