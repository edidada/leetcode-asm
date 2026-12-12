# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4065. Rearrange Array by Removing Distinct Values
    # int *rearrangeArray(int *nums, int numsSize, int *returnSize)
    # 第 r 轮输出的就是"出现次数 >= r"的所有不同值（升序）。先排序计数，再按轮次拼接。
    #
    # System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize
    .bss
    .balign 8
ra_buf:
    .zero 100005 * 4
ra_val:
    .zero 100005 * 4
ra_cnt:
    .zero 100005 * 4
ra_out:
    .zero 100005 * 4
    .text
    .globl rearrangeArray
rearrangeArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    movq %rdx, %r13  # returnSize
    leaq ra_buf(%rip), %rbx
    # 复制
    xorl %ecx, %ecx
.LrearrangeArraycopy:
    cmpl %r12d, %ecx
    jge .LrearrangeArraysortinit
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LrearrangeArraycopy
.LrearrangeArraysortinit:
    # 插入排序
    movl $1, %ecx
.LrearrangeArrayouter:
    cmpl %r12d, %ecx
    jge .LrearrangeArraycompress
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl %ecx, %r8d
.LrearrangeArrayshift:
    testl %r8d, %r8d
    jz .LrearrangeArrayplace
    movl %r8d, %eax
    decl %eax
    movslq %eax, %r9
    movl (%rbx,%r9,4), %r10d
    cmpl %edx, %r10d
    jle .LrearrangeArrayplace
    movslq %r8d, %r9
    movl %r10d, (%rbx,%r9,4)
    decl %r8d
    jmp .LrearrangeArrayshift
.LrearrangeArrayplace:
    movslq %r8d, %r9
    movl %edx, (%rbx,%r9,4)
    incl %ecx
    jmp .LrearrangeArrayouter
.LrearrangeArraycompress:
    leaq ra_val(%rip), %rbp
    leaq ra_cnt(%rip), %r14
    xorl %r15d, %r15d  # 不同值个数
    xorl %ecx, %ecx
.LrearrangeArraycloop:
    cmpl %r12d, %ecx
    jge .LrearrangeArrayemitinit
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    testl %r15d, %r15d
    jz .LrearrangeArraynewval
    movl %r15d, %eax
    decl %eax
    movslq %eax, %rax
    cmpl (%rbp,%rax,4), %edx
    jne .LrearrangeArraynewval
    incl (%r14,%rax,4)
    jmp .LrearrangeArraynextc
.LrearrangeArraynewval:
    movslq %r15d, %rax
    movl %edx, (%rbp,%rax,4)
    movl $1, (%r14,%rax,4)
    incl %r15d
.LrearrangeArraynextc:
    incl %ecx
    jmp .LrearrangeArraycloop
.LrearrangeArrayemitinit:
    # 最大次数
    xorl %r8d, %r8d
    xorl %ecx, %ecx
.LrearrangeArraymaxc:
    cmpl %r15d, %ecx
    jge .LrearrangeArrayroundinit
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edx
    cmpl %r8d, %edx
    jle .LrearrangeArraymaxnext
    movl %edx, %r8d
.LrearrangeArraymaxnext:
    incl %ecx
    jmp .LrearrangeArraymaxc
.LrearrangeArrayroundinit:
    leaq ra_out(%rip), %r9
    xorl %r10d, %r10d  # 输出长度
    movl $1, %ecx  # 轮次 r
.LrearrangeArrayround:
    cmpl %r8d, %ecx
    jg .LrearrangeArraydone
    xorl %edx, %edx  # 值下标
.LrearrangeArrayvloop:
    cmpl %r15d, %edx
    jge .LrearrangeArraynextround
    movslq %edx, %rax
    cmpl %ecx, (%r14,%rax,4)
    jl .LrearrangeArrayvnext
    movl (%rbp,%rax,4), %r11d
    movslq %r10d, %rax
    movl %r11d, (%r9,%rax,4)
    incl %r10d
.LrearrangeArrayvnext:
    incl %edx
    jmp .LrearrangeArrayvloop
.LrearrangeArraynextround:
    incl %ecx
    jmp .LrearrangeArrayround
.LrearrangeArraydone:
    movl %r10d, (%r13)
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

