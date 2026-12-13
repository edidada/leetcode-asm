; LeetCode 445. Add Two Numbers II
; struct ListNode *addTwoNumbers(struct ListNode *l1, struct ListNode *l2)
; 先反转两条链表，从低位加起，再反转结果。
default rel

extern malloc

section .text
global addTwoNumbers

; rdi = 链表头，rax = 反转后的新头
rev445:
    xor     eax, eax
.rl:
    test    rdi, rdi
    jz      .rd
    mov     rdx, [rdi + 8]
    mov     [rdi + 8], rax
    mov     rax, rdi
    mov     rdi, rdx
    jmp     .rl
.rd:
    ret

addTwoNumbers:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12, rsi
    mov     rdi, rbx
    call    rev445
    mov     r13, rax                ; a
    mov     rdi, r12
    call    rev445
    mov     r14, rax                ; b
    xor     r15d, r15d              ; 进位
    xor     ebp, ebp                ; 结果头
    xor     ebx, ebx                ; 结果尾
.loop:
    mov     eax, r15d
    test    r13, r13
    jz      .n1
    add     eax, [r13]
    mov     r13, [r13 + 8]
.n1:
    test    r14, r14
    jz      .n2
    add     eax, [r14]
    mov     r14, [r14 + 8]
.n2:
    xor     edx, edx
    cmp     eax, 10
    jl      .noc
    sub     eax, 10
    mov     edx, 1
.noc:
    mov     r15d, edx
    mov     [rsp], rax
    mov     edi, 16
    call    malloc wrt ..plt
    mov     rdx, [rsp]
    mov     [rax], edx
    mov     qword [rax + 8], 0
    test    rbp, rbp
    jnz     .app
    mov     rbp, rax
    mov     rbx, rax
    jmp     .cont
.app:
    mov     [rbx + 8], rax
    mov     rbx, rax
.cont:
    mov     edx, r15d
    or      rdx, r13
    or      rdx, r14
    jnz     .loop
    mov     rdi, rbp
    call    rev445
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits