; LeetCode 1007. Minimum Domino Rotations For Equal Row
; int minDominoRotations(int* tops, int topsSize, int* bottoms, int bottomsSize)
;
; 候选值只能是 1..6：对每个值统计「让上排全为该值」和「让下排全为该值」所需的交换次数。

section .text
global minDominoRotations
minDominoRotations:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     r14d, 0x7fffffff
    mov     r15d, 1
.vl:
    cmp     r15d, 6
    jg      .vd
    xor     ebp, ebp
    xor     r8d, r8d
    xor     r9d, r9d
    xor     r10d, r10d
.il:
    cmp     r9d, r12d
    jge     .ild
    movsxd  rax, r9d
    mov     ecx, [rbx + rax*4]
    mov     edx, [r13 + rax*4]
    cmp     ecx, r15d
    je      .tok
    cmp     edx, r15d
    jne     .bad
    inc     ebp
    jmp     .ni
.tok:
    cmp     edx, r15d
    je      .ni
    inc     r8d
.ni:
    inc     r9d
    jmp     .il
.bad:
    mov     r10d, 1
.ild:
    test    r10d, r10d
    jnz     .nv
    mov     eax, ebp
    cmp     r8d, eax
    jge     .c
    mov     eax, r8d
.c:
    cmp     eax, r14d
    jge     .nv
    mov     r14d, eax
.nv:
    inc     r15d
    jmp     .vl
.vd:
    mov     eax, r14d
    cmp     r14d, 0x7fffffff
    jne     .out
    mov     eax, -1
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits