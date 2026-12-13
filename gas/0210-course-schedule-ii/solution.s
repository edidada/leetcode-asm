# LeetCode 210. Course Schedule II
# int *findOrder(int numCourses, int **prerequisites, int prerequisitesSize,
#                int *prerequisitesColSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 4
head210:  .zero 8020
indeg210: .zero 8020
to210:    .zero 20020
nxt210:   .zero 20020
q210:     .zero 8020
res210:   .zero 8020
m210:     .zero 4

    .text
    .globl  findOrder
    .type   findOrder, @function
findOrder:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    movq    %rsi, %rbp
    movl    %edx, m210(%rip)
    movq    %rcx, %r15
    movl    $0, (%r15)
    leaq    head210(%rip), %r13
    leaq    indeg210(%rip), %r14
    leaq    to210(%rip), %rbx
    leaq    nxt210(%rip), %r11

    testl   %r12d, %r12d
    jz      .Lfo_empty

    xorl    %ecx, %ecx
.Lfo_init:
    cmpl    %r12d, %ecx
    jge     .Lfo_init_done
    movl    $-1, (%r13,%rcx,4)
    movl    $0, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lfo_init
.Lfo_init_done:
    xorl    %r9d, %r9d
.Lfo_edges:
    cmpl    m210(%rip), %r9d
    jge     .Lfo_edges_done
    movq    (%rbp,%r9,8), %rax
    movl    (%rax), %ecx
    movl    4(%rax), %edx
    movl    %ecx, (%rbx,%r9,4)
    movl    (%r13,%rdx,4), %eax
    movl    %eax, (%r11,%r9,4)
    movl    %r9d, (%r13,%rdx,4)
    incl    (%r14,%rcx,4)
    incl    %r9d
    jmp     .Lfo_edges
.Lfo_edges_done:
    leaq    q210(%rip), %r10
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Lfo_zero:
    cmpl    %r12d, %ecx
    jge     .Lfo_zero_done
    cmpl    $0, (%r14,%rcx,4)
    jne     .Lfo_z_next
    movl    %ecx, (%r10,%rdx,4)
    incl    %edx
.Lfo_z_next:
    incl    %ecx
    jmp     .Lfo_zero
.Lfo_zero_done:
    leaq    res210(%rip), %rdi
    xorl    %ecx, %ecx
    xorl    %r8d, %r8d
    xorl    %esi, %esi
.Lfo_bfs:
    cmpl    %edx, %ecx
    jge     .Lfo_bfs_done
    movl    (%r10,%rcx,4), %eax
    incl    %ecx
    movl    %eax, (%rdi,%r8,4)
    incl    %r8d
    incl    %esi
    movl    (%r13,%rax,4), %r9d
.Lfo_nb:
    cmpl    $-1, %r9d
    je      .Lfo_bfs
    movl    (%rbx,%r9,4), %r11d
    decl    (%r14,%r11,4)
    jnz     .Lfo_nb_next
    movl    %r11d, (%r10,%rdx,4)
    incl    %edx
.Lfo_nb_next:
    leaq    nxt210(%rip), %rax
    movl    (%rax,%r9,4), %r9d
    jmp     .Lfo_nb
.Lfo_bfs_done:
    cmpl    %r12d, %esi
    jne     .Lfo_empty
    movl    %r8d, (%r15)
    movq    %rdi, %rax
    jmp     .Lfo_ret
.Lfo_empty:
    leaq    res210(%rip), %rax
.Lfo_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findOrder, .-findOrder

    .section .note.GNU-stack,"",@progbits