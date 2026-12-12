# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1338. Reduce Array Size to The Half
    # int minSetSize(int *arr, int arrSize)
    # 统计每个值出现次数，按次数降序贪心删除，直到删掉的元素数不少于一半。
    #
    # System V AMD64 ABI: rdi = arr, esi = arrSize
    .equ VMAX, 100001
    .bss
    .balign 4
rh_cnt:
    .zero 100001 * 4
rh_freq:
    .zero 100001 * 4
    .text
    .globl minSetSize
minSetSize:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d  # n
    leaq rh_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $100001, %ecx
    rep stosl
    xorl %ecx, %ecx
.LminSetSizecount:
    cmpl %r13d, %ecx
    jge .LminSetSizebuild
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    leaq rh_cnt(%rip), %rdi
    incl (%rdi,%rdx,4)
    incl %ecx
    jmp .LminSetSizecount
.LminSetSizebuild:
    # 收集非零频次
    leaq rh_freq(%rip), %rsi
    leaq rh_cnt(%rip), %rdi
    xorl %ecx, %ecx  # 值
    xorl %r14d, %r14d  # 频次个数
.LminSetSizefill:
    cmpl $100001, %ecx
    jge .LminSetSizesorted
    movl (%rdi,%rcx,4), %eax
    testl %eax, %eax
    jz .LminSetSizefillnext
    movslq %r14d, %rdx
    movl %eax, (%rsi,%rdx,4)
    incl %r14d
.LminSetSizefillnext:
    incl %ecx
    jmp .LminSetSizefill
.LminSetSizesorted:
    # 频次降序插入排序
    movl $1, %r8d
.LminSetSizesout:
    cmpl %r14d, %r8d
    jge .LminSetSizegreedy
    movslq %r8d, %rax
    movl (%rsi,%rax,4), %r9d
    movl %r8d, %ecx
.LminSetSizesshift:
    testl %ecx, %ecx
    jle .LminSetSizesplace
    movslq %ecx, %rax
    movl -4(%rsi,%rax,4), %r10d
    cmpl %r9d, %r10d
    jge .LminSetSizesplace
    movl %r10d, (%rsi,%rax,4)
    decl %ecx
    jmp .LminSetSizesshift
.LminSetSizesplace:
    movslq %ecx, %rax
    movl %r9d, (%rsi,%rax,4)
    incl %r8d
    jmp .LminSetSizesout
.LminSetSizegreedy:
    movl %r13d, %eax
    incl %eax
    shrl $1, %eax  # 目标：删掉至少 ceil(n/2)
    xorl %ecx, %ecx  # 已删
    xorl %ebp, %ebp  # 集合大小
    xorl %edx, %edx  # 索引
.LminSetSizegloop:
    cmpl %eax, %ecx
    jge .LminSetSizeout
    movslq %edx, %r8
    movl (%rsi,%r8,4), %r9d
    addl %r9d, %ecx
    incl %ebp
    incl %edx
    jmp .LminSetSizegloop
.LminSetSizeout:
    movl %ebp, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

