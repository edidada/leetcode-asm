; LeetCode 1144. Decrease Elements To Make Array Zigzag
; int movesToMakeZzigzag(int* nums, int n)
;
; 只有两种最终形态：偶数位置为峰，或奇数位置为峰。
; 对每种形态，把该位置的数降到"两侧邻居最小值 - 1"，代价累加，两种取小。

section .text
global movesToMakeZigzag
movesToMakeZigzag:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    xor     r13d, r13d
    xor     r14d, r14d
    mov     ebp, 0
.par:
    cmp     ebp, 2
    jge     .pd
    xor     r15d, r15d
    mov     ecx, ebp
    mov     r8d, r15d
    xor     r8d, r8d
.i:
    cmp     ecx, r12d
    jge     .id
    mov     r9d, 2147483647
    test    ecx, ecx
    jz      .n1
    mov     eax, ecx
    dec     eax
    cdqe
    mov     eax, [rbx + rax*4]
    cmp     eax, r9d
    jge     .n1
    mov     r9d, eax
.n1:
    mov     eax, ecx
    inc     eax
    cmp     eax, r12d
    jge     .n2
    cdqe
    mov     eax, [rbx + rax*4]
    cmp     eax, r9d
    jge     .n2
    mov     r9d, eax
.n2:
    dec     r9d
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    sub     eax, r9d
    jle     .n3
    add     r15d, eax
.n3:
    add     ecx, 2
    jmp     .i
.id:
    cmp     ebp, 0
    jne     .odd
    mov     r13d, r15d
    jmp     .pn
.odd:
    mov     r14d, r15d
.pn:
    inc     ebp
    jmp     .par
.pd:
    mov     eax, r13d
    cmp     r14d, eax
    jge     .f
    mov     eax, r14d
.f:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits