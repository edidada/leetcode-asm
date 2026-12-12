# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3331. Find Subtree Sizes After Changes
    # int *findSubtreeSizes(int *parent, int parentSize, char *s, int *returnSize)
    # 1. 对原树做 DFS 先序，维护当前路径上每种字符最近出现的结点，
    #    把每个结点改接到最近的同字符祖先（不存在则保持原父亲）。
    # 2. 按先序逆序累加子树大小。
    #
    # System V AMD64 ABI: rdi = parent, esi = parentSize, rdx = s, rcx = returnSize
    .bss
    .balign 4
t3331_head:
    .zero 100005 * 4
t3331_next:
    .zero 100005 * 4
t3331_stack:
    .zero 100005 * 4
t3331_order:
    .zero 100005 * 4
t3331_path:
    .zero 100005 * 4
t3331_cprev:
    .zero 100005 * 4
t3331_np:
    .zero 100005 * 4
t3331_size:
    .zero 100005 * 4
t3331_top:
    .zero 26 * 4
    .text
    .globl findSubtreeSizes
findSubtreeSizes:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rcx  # returnSize
    movq %rdi, %r12  # parent
    movl %esi, %r13d  # n
    movq %rdx, %r14  # s
    # head[0..n-1] = -1
    leaq t3331_head(%rip), %r8
    movq %r8, %rdi
    movl $-1, %eax
    movl %r13d, %ecx
    rep stosl
    # 建立孩子链表
    leaq t3331_next(%rip), %r9
    movl $1, %ecx
.LfindSubtreeSizesbuild:
    cmpl %r13d, %ecx
    jge .LfindSubtreeSizesdfs
    movslq (%r12,%rcx,4), %rax
    movl (%r8,%rax,4), %edx
    movl %edx, (%r9,%rcx,4)
    movl %ecx, (%r8,%rax,4)
    incl %ecx
    jmp .LfindSubtreeSizesbuild
    # 先序遍历
.LfindSubtreeSizesdfs:
    leaq t3331_stack(%rip), %r8
    movl $0, (%r8)
    movl $1, %r9d
    leaq t3331_order(%rip), %r10
    xorl %r11d, %r11d
    leaq t3331_head(%rip), %rsi
    leaq t3331_next(%rip), %rdi
.LfindSubtreeSizesdloop:
    testl %r9d, %r9d
    jz .LfindSubtreeSizespath_prep
    decl %r9d
    movl (%r8,%r9,4), %edx
    movl %edx, (%r10,%r11,4)
    incl %r11d
    movl (%rsi,%rdx,4), %eax
.LfindSubtreeSizescloop:
    cmpl $-1, %eax
    je .LfindSubtreeSizesdloop
    movl %eax, (%r8,%r9,4)
    incl %r9d
    movl (%rdi,%rax,4), %eax
    jmp .LfindSubtreeSizescloop
.LfindSubtreeSizespath_prep:
    leaq t3331_top(%rip), %r8
    movq %r8, %rdi
    movl $-1, %eax
    movl $26, %ecx
    rep stosl
    leaq t3331_path(%rip), %r9
    leaq t3331_cprev(%rip), %r10
    leaq t3331_np(%rip), %rbp
    leaq t3331_order(%rip), %rdi
    xorl %edx, %edx  # path 深度
    xorl %ecx, %ecx  # order 下标
.LfindSubtreeSizesploop:
    cmpl %r11d, %ecx
    jge .LfindSubtreeSizessizes
    movl (%rdi,%rcx,4), %eax  # v
    movslq (%r12,%rax,4), %rbx  # 原父亲
.LfindSubtreeSizespop:
    testl %edx, %edx
    jz .LfindSubtreeSizespop_done
    leal -1(%rdx), %esi
    cmpl %ebx, (%r9,%rsi,4)
    je .LfindSubtreeSizespop_done
    movl (%r9,%rsi,4), %esi  # u
    decl %edx
    movzbl (%r14,%rsi,1), %eax
    subl $97, %eax
    movl (%r10,%rsi,4), %esi
    movl %esi, (%r8,%rax,4)
    jmp .LfindSubtreeSizespop
.LfindSubtreeSizespop_done:
    movl (%rdi,%rcx,4), %eax  # 重新取 v
    movzbl (%r14,%rax,1), %esi
    subl $97, %esi
    movl (%r8,%rsi,4), %ebx  # 最近同字符祖先
    testl %ebx, %ebx
    jns .LfindSubtreeSizeshas_anc
    movslq (%r12,%rax,4), %rbx  # 没有则保持原父亲
.LfindSubtreeSizeshas_anc:
    movl %ebx, (%rbp,%rax,4)
    movl (%r8,%rsi,4), %ebx
    movl %ebx, (%r10,%rax,4)  # cprev[v] = 旧栈顶
    movl %eax, (%r8,%rsi,4)  # top[ch] = v
    movl %eax, (%r9,%rdx,4)  # path[depth] = v
    incl %edx
    incl %ecx
    jmp .LfindSubtreeSizesploop
.LfindSubtreeSizessizes:
    leaq t3331_size(%rip), %rdi
    movl $1, %eax
    movl %r13d, %ecx
    rep stosl
    leaq t3331_order(%rip), %rsi
    leaq t3331_size(%rip), %rdi
    leaq t3331_np(%rip), %rbp
    movl %r11d, %ecx
    decl %ecx
.LfindSubtreeSizesrev:
    testl %ecx, %ecx
    js .LfindSubtreeSizesout
    movl (%rsi,%rcx,4), %eax
    movl (%rbp,%rax,4), %edx
    testl %edx, %edx
    js .LfindSubtreeSizesrev_next
    movl (%rdi,%rax,4), %r8d
    addl %r8d, (%rdi,%rdx,4)
.LfindSubtreeSizesrev_next:
    decl %ecx
    jmp .LfindSubtreeSizesrev
.LfindSubtreeSizesout:
    popq %rcx
    movl %r13d, (%rcx)
    leaq t3331_size(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

