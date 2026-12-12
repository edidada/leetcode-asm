; LeetCode 3171. Find Subarray With Bitwise OR Closest to K
; int minimumDifference(int* nums, int numsSize, int k)
;
default rel

section .bss
align 4
od_a:   resd 64
od_b:   resd 64

section .text
global minimumDifference
minimumDifference:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12d, esi
    mov     r13d, edx
    lea     r14, [rel od_a]
    lea     r15, [rel od_b]
    xor     ebx, ebx
    mov     r8d, 0x7fffffff
    xor     ecx, ecx
.rl:
    cmp     ecx, r12d
    jge     .rd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rsp], edx
    mov     [r15], edx
    mov     r9d, 1
    xor     r10d, r10d
.p1:
    cmp     r10d, ebx
    jge     .p1d
    movsxd  rax, r10d
    mov     eax, [r14 + rax*4]
    or      eax, edx
    mov     r11d, r9d
    dec     r11d
    movsxd  r11, r11d
    cmp     eax, [r15 + r11*4]
    je      .p1n
    movsxd  r11, r9d
    mov     [r15 + r11*4], eax
    inc     r9d
.p1n:
    inc     r10d
    jmp     .p1
.p1d:
    xor     r10d, r10d
.p2:
    cmp     r10d, r9d
    jge     .p2d
    movsxd  rax, r10d
    mov     eax, [r15 + rax*4]
    sub     eax, r13d
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx
    cmp     eax, r8d
    jge     .p2n
    mov     r8d, eax
.p2n:
    inc     r10d
    jmp     .p2
.p2d:
    xor     r10d, r10d
.cp3:
    cmp     r10d, r9d
    jge     .cp3d
    movsxd  rax, r10d
    mov     edx, [r15 + rax*4]
    mov     [r14 + rax*4], edx
    inc     r10d
    jmp     .cp3
.cp3d:
    mov     ebx, r9d
    test    r8d, r8d
    jz      .rd
    inc     ecx
    jmp     .rl
.rd:
    mov     eax, r8d
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
