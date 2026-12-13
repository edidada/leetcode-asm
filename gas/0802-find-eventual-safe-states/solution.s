# LeetCode 802. Find Eventual Safe States
# int *eventualSafeNodes(int **graph, int graphSize, int *graphColSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
color802:
    .zero 8192*4
out802:
    .zero 8192*4
rs802:
    .zero 8
cnt802:
    .zero 4

    .text
    .globl  eventualSafeNodes
    .type   eventualSafeNodes, @function
eventualSafeNodes:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %ebp
    movq    %rdx, %r13
    movq    %rcx, rs802(%rip)
    leaq    color802(%rip), %r14
    leaq    out802(%rip), %r15
    movl    $0, cnt802(%rip)
    xorl    %ecx, %ecx
.Les_ini:
    cmpl    %ebp, %ecx
    jge     .Les_inid
    movl    $-1, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Les_ini
.Les_inid:
    xorl    %ebx, %ebx
.Les_scan:
    cmpl    %ebp, %ebx
    jge     .Les_fin
    movl    %ebx, %edi
    call    .Les_dfs
    testl   %eax, %eax
    jz      .Les_skip
    movl    cnt802(%rip), %eax
    movl    %ebx, (%r15,%rax,4)
    incl    %eax
    movl    %eax, cnt802(%rip)
.Les_skip:
    incl    %ebx
    jmp     .Les_scan
.Les_fin:
    movl    cnt802(%rip), %eax
    movq    rs802(%rip), %rcx
    movl    %eax, (%rcx)
    movq    %r15, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Les_dfs:
    pushq   %rbp
    pushq   %rbx
    movl    %edi, %ebp
    movl    (%r14,%rbp,4), %eax
    cmpl    $2, %eax
    je      .Les_true
    cmpl    $1, %eax
    je      .Les_false
    movl    $1, (%r14,%rbp,4)
    xorl    %ebx, %ebx
.Les_k:
    movl    (%r13,%rbp,4), %eax
    cmpl    %eax, %ebx
    jge     .Les_succ
    movq    (%r12,%rbp,8), %rax
    movl    (%rax,%rbx,4), %edi
    call    .Les_dfs
    testl   %eax, %eax
    jz      .Les_false
    incl    %ebx
    jmp     .Les_k
.Les_succ:
    movl    $2, (%r14,%rbp,4)
.Les_true:
    movl    $1, %eax
    jmp     .Les_dret
.Les_false:
    xorl    %eax, %eax
.Les_dret:
    popq    %rbx
    popq    %rbp
    ret
    .size   eventualSafeNodes, .-eventualSafeNodes

    .section .note.GNU-stack,"",@progbits
