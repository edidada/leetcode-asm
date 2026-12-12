; LeetCode 2909. Minimum Sum of Mountain Triplets II
; int minimumSum(int* nums, int numsSize)
;
default rel

section .bss
align 4
pre9b:  resd 100005
suf9b:  resd 100005

section .text
global minimumSum
minimumSum:
    lea     r8, [rel pre9b]
    lea     r9, [rel suf9b]
    mov     eax, [rdi]
    xor     ecx, ecx
.p:
    cmp     ecx, esi
    jge     .pd
    movsxd  rdx, ecx
    mov     r10d, [rdi + rdx*4]
    cmp     r10d, eax
    jge     .pn
    mov     eax, r10d
.pn:
    mov     [r8 + rdx*4], eax
    inc     ecx
    jmp     .p
.pd:
    mov     ecx, esi
    dec     ecx
    movsxd  rdx, ecx
    mov     eax, [rdi + rdx*4]
.s:
    test    ecx, ecx
    js      .sd
    movsxd  rdx, ecx
    mov     r10d, [rdi + rdx*4]
    cmp     r10d, eax
    jge     .sn
    mov     eax, r10d
.sn:
    mov     [r9 + rdx*4], eax
    dec     ecx
    jmp     .s
.sd:
    mov     eax, 0x7fffffff
    mov     ecx, 1
.l:
    mov     edx, esi
    dec     edx
    cmp     ecx, edx
    jge     .ld
    movsxd  rdx, ecx
    mov     r10d, [rdi + rdx*4]
    cmp     r10d, [r8 + rdx*4 - 4]
    jle     .nx
    cmp     r10d, [r9 + rdx*4 + 4]
    jle     .nx
    add     r10d, [r8 + rdx*4 - 4]
    add     r10d, [r9 + rdx*4 + 4]
    cmp     r10d, eax
    jge     .nx
    mov     eax, r10d
.nx:
    inc     ecx
    jmp     .l
.ld:
    cmp     eax, 0x7fffffff
    jne     .r
    mov     eax, -1
.r:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
