# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3310. Remove Methods From Project
    # int *remainingMethods(int n, int k, int **invocations, int invocationsSize,
    #                       int *invocationsColSize, int *returnSize)
    # 先求从 k 出发可达的“可疑方法”集合；若存在集合外的方法调用集合内的方法，
    # 则所有方法都必须保留；否则返回未标记的方法（升序）。
    #
    # System V AMD64 ABI: rdi = n, esi = k, rdx = invocations, ecx = invocationsSize,
    #                     r8 = invocationsColSize, r9 = returnSize
    .bss
    .balign 4
t3310_head:
    .zero 100005 * 4
t3310_next:
    .zero 100005 * 4
t3310_to:
    .zero 100005 * 4
t3310_susp:
    .zero 100005 * 1
t3310_stack:
    .zero 100005 * 4
t3310_res:
    .zero 100005 * 4
    .text
    .globl remainingMethods
remainingMethods:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movl %esi, %r13d  # k
    movq %rdx, %r14  # invocations
    movl %ecx, %r15d  # invocationsSize
    movq %r9, %rbx  # returnSize
    # 清空可疑标记
    leaq t3310_susp(%rip), %rdi
    xorl %eax, %eax
    movl %r12d, %ecx
    rep stosb
    # 清空输出缓冲
    leaq t3310_res(%rip), %rdi
    xorl %eax, %eax
    movl %r12d, %ecx
    rep stosl
    # head[0..n-1] = -1
    leaq t3310_head(%rip), %rdi
    movl $-1, %eax
    movl %r12d, %ecx
    rep stosl
    # 建立邻接表（head / next / to）
    leaq t3310_head(%rip), %r8
    leaq t3310_next(%rip), %r9
    leaq t3310_to(%rip), %r10
    xorl %ecx, %ecx
.LremainingMethodsbuild:
    cmpl %r15d, %ecx
    jge .LremainingMethodsbfs_setup
    movq (%r14,%rcx,8), %rax
    movl (%rax), %edx  # u
    movl 4(%rax), %esi  # v
    movl (%r8,%rdx,4), %eax
    movl %eax, (%r9,%rcx,4)
    movl %ecx, (%r8,%rdx,4)
    movl %esi, (%r10,%rcx,4)
    incl %ecx
    jmp .LremainingMethodsbuild
.LremainingMethodsbfs_setup:
    leaq t3310_susp(%rip), %rdi
    leaq t3310_stack(%rip), %r8
    leaq t3310_head(%rip), %r10
    leaq t3310_next(%rip), %r11
    leaq t3310_to(%rip), %rbp
    movb $1, (%rdi,%r13,1)
    movl %r13d, (%r8)
    movl $1, %r9d
.LremainingMethodsbfs:
    testl %r9d, %r9d
    jz .LremainingMethodscheck
    decl %r9d
    movl (%r8,%r9,4), %edx  # u
    movl (%r10,%rdx,4), %eax
.LremainingMethodsedge:
    cmpl $-1, %eax
    je .LremainingMethodsbfs
    movl (%rbp,%rax,4), %ecx  # v
    cmpb $0, (%rdi,%rcx,1)
    jne .LremainingMethodsedge_next
    movb $1, (%rdi,%rcx,1)
    movl %ecx, (%r8,%r9,4)
    incl %r9d
.LremainingMethodsedge_next:
    movl (%r11,%rax,4), %eax
    jmp .LremainingMethodsedge
.LremainingMethodscheck:
    xorl %ecx, %ecx
.LremainingMethodschk_loop:
    cmpl %r15d, %ecx
    jge .LremainingMethodsfilter
    movq (%r14,%rcx,8), %rax
    movl (%rax), %edx
    cmpb $0, (%rdi,%rdx,1)
    jne .LremainingMethodschk_next
    movl 4(%rax), %esi
    cmpb $0, (%rdi,%rsi,1)
    je .LremainingMethodschk_next
    jmp .LremainingMethodsall
.LremainingMethodschk_next:
    incl %ecx
    jmp .LremainingMethodschk_loop
.LremainingMethodsall:
    leaq t3310_res(%rip), %r8
    xorl %ecx, %ecx
.LremainingMethodsfill_all:
    cmpl %r12d, %ecx
    jge .LremainingMethodsall_done
    movl %ecx, (%r8,%rcx,4)
    incl %ecx
    jmp .LremainingMethodsfill_all
.LremainingMethodsall_done:
    movl %r12d, (%rbx)
    movq %r8, %rax
    jmp .LremainingMethodsret
.LremainingMethodsfilter:
    leaq t3310_res(%rip), %r8
    xorl %ecx, %ecx
    xorl %edx, %edx
.LremainingMethodsfilt_loop:
    cmpl %r12d, %ecx
    jge .LremainingMethodsfilt_done
    cmpb $0, (%rdi,%rcx,1)
    jne .LremainingMethodsfilt_next
    movl %ecx, (%r8,%rdx,4)
    incl %edx
.LremainingMethodsfilt_next:
    incl %ecx
    jmp .LremainingMethodsfilt_loop
.LremainingMethodsfilt_done:
    movl %edx, (%rbx)
    movq %r8, %rax
.LremainingMethodsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

