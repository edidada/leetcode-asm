# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2246. Longest Path With Different Adjacent Characters
    # int longestPath(int* parent, int parentSize, char* s)
    #
    # parent[i] < i，因此按下标从大到小把子树高度并到父节点：
    # 只有 s[i] != s[parent] 才能接上，每个节点保留最大的两条子链。
    .bss
d1_46:
    .zero 100005 * 4
d2_46:
    .zero 100005 * 4
h46:
    .zero 100005 * 4
    .text
    .globl longestPath
longestPath:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # parent
    movl %esi, %r12d  # n
    movq %rdx, %r13  # s
    movl $1, %r14d  # ans 至少为 1
    # 清 d1/d2
    xorl %ecx, %ecx
.LlongestPathz:
    cmpl %r12d, %ecx
    jge .LlongestPathzd
    movslq %ecx, %rax
    leaq d1_46(%rip), %r8
    movl $0, (%r8,%rax,4)
    leaq d2_46(%rip), %r8
    movl $0, (%r8,%rax,4)
    incl %ecx
    jmp .LlongestPathz
.LlongestPathzd:
    movl %r12d, %r15d
    decl %r15d  # i = n-1 .. 1
.LlongestPathloop:
    cmpl $1, %r15d
    jl .LlongestPathdone
    # h[i] = 1 + d1[i]
    leaq d1_46(%rip), %r8
    movslq %r15d, %rax
    movl (%r8,%rax,4), %ecx
    movl %ecx, %edx
    incl %edx  # h
    leaq h46(%rip), %r8
    movl %edx, (%r8,%rax,4)
    # 经过 i 的最长路径 = 1 + d1 + d2
    leaq d2_46(%rip), %r8
    movl (%r8,%rax,4), %r9d
    movl %ecx, %r10d
    addl %r9d, %r10d
    incl %r10d
    cmpl %r14d, %r10d
    jle .LlongestPathnobest
    movl %r10d, %r14d
.LlongestPathnobest:
    cmpl %r14d, %edx
    jle .LlongestPathnobest2
    movl %edx, %r14d
.LlongestPathnobest2:
    # 向父节点传递
    movslq %r15d, %rax
    movl (%rbx,%rax,4), %r8d  # p
    movslq %r15d, %r9
    movzbl (%r13,%r9,1), %r10d
    movslq %r8d, %r9
    movzbl (%r13,%r9,1), %r11d
    cmpl %r11d, %r10d
    je .LlongestPathnx
    # cand = h[i]
    leaq h46(%rip), %r10
    movslq %r15d, %rax
    movl (%r10,%rax,4), %edx  # cand
    leaq d1_46(%rip), %r10
    movl (%r10,%r9,4), %ecx
    cmpl %ecx, %edx
    jle .LlongestPathtryd2
    # d2[p] = d1[p]; d1[p] = cand
    leaq d2_46(%rip), %r11
    movl %ecx, (%r11,%r9,4)
    movl %edx, (%r10,%r9,4)
    jmp .LlongestPathnx
.LlongestPathtryd2:
    leaq d2_46(%rip), %r11
    movl (%r11,%r9,4), %ecx
    cmpl %ecx, %edx
    jle .LlongestPathnx
    movl %edx, (%r11,%r9,4)
.LlongestPathnx:
    decl %r15d
    jmp .LlongestPathloop
.LlongestPathdone:
    # 根节点的组合
    leaq d1_46(%rip), %r8
    movl (%r8), %ecx
    leaq d2_46(%rip), %r8
    movl (%r8), %edx
    movl %ecx, %eax
    addl %edx, %eax
    incl %eax
    cmpl %r14d, %eax
    jle .LlongestPathd2
    movl %eax, %r14d
.LlongestPathd2:
    movl %ecx, %eax
    incl %eax
    cmpl %r14d, %eax
    jle .LlongestPathret
    movl %eax, %r14d
.LlongestPathret:
    movl %r14d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

