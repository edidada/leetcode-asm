; LeetCode 117. Populating Next Right Pointers in Each Node II
; struct Node *connectII(struct Node *root)

default rel

%define MAXQ 8192

section .bss
align 8
c17_q: resq MAXQ

section .text

global connectII
connectII:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    test    rdi, rdi
    jz      .done

    lea     r13, [rel c17_q]
    mov     [r13], r12
    xor     ebx, ebx
    mov     ebp, 1
.level:
    cmp     ebx, ebp
    jge     .done
    mov     r15d, ebp
    mov     r14d, ebx
.link:
    cmp     r14d, r15d
    jge     .nextlevel
    movsxd  rcx, r14d
    mov     rax, [r13 + rcx*8]
    lea     edx, [r14d + 1]
    cmp     edx, r15d
    jge     .nolink
    movsxd  rdx, edx
    mov     rdx, [r13 + rdx*8]
    mov     [rax + 24], rdx
    jmp     .kids
.nolink:
    mov     qword [rax + 24], 0
.kids:
    mov     rdx, [rax + 8]
    test    rdx, rdx
    jz      .kid2
    movsxd  rcx, ebp
    mov     [r13 + rcx*8], rdx
    inc     ebp
.kid2:
    mov     rdx, [rax + 16]
    test    rdx, rdx
    jz      .kid3
    movsxd  rcx, ebp
    mov     [r13 + rcx*8], rdx
    inc     ebp
.kid3:
    inc     r14d
    jmp     .link
.nextlevel:
    mov     ebx, r15d
    jmp     .level

.done:
    mov     rax, r12
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
