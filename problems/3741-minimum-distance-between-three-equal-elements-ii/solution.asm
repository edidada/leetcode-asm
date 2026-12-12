; LeetCode 3741. Minimum Distance Between Three Equal Elements II
; int minimumDistance(int* nums, int numsSize)
;
default rel

section .bss
align 4
l1a:    resd 100005
l2a:    resd 100005

section .text
global minimumDistance
minimumDistance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r15, rdi
    lea     rdi, [rel l1a]
    mov     ecx, 50002
    mov     eax, -1
    rep stosd
    lea     rdi, [rel l2a]
    mov     ecx, 50002
    mov     eax, -1
    rep stosd
    lea     r12, [rel l1a]
    lea     r13, [rel l2a]
    mov     r14, 0x7fffffffffffffff
    xor     ebx, ebx
.l:
    cmp     ebx, esi
    jge     .ld
    movsxd  rax, ebx
    mov     eax, [r15 + rax*4]
    movsxd  rax, eax
    mov     ecx, [r13 + rax*4]
    cmp     ecx, -1
    je      .nw
    mov     edx, ebx
    sub     edx, ecx
    add     edx, edx
    movsxd  rdx, edx
    cmp     rdx, r14
    jge     .nw
    mov     r14, rdx
.nw:
    mov     ecx, [r12 + rax*4]
    mov     [r13 + rax*4], ecx
    mov     [r12 + rax*4], ebx
    inc     ebx
    jmp     .l
.ld:
    cmp     r14, 0x7fffffffffffffff
    jne     .fin
    mov     eax, -1
    jmp     .ret
.fin:
    mov     eax, r14d
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
