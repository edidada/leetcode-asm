# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1282. Group the People Given the Group Size They Belong To
    # int **groupThePeople(int *groupSizes, int groupSizesSize, int *returnSize)
    # 按组大小 s 从 1 到 n 枚举，把大小为 s 的人按顺序每 s 个切分成一组。
    #
    # System V AMD64 ABI: rdi = groupSizes, esi = n, rdx = returnSize
    .bss
    .balign 8
gp_data:
    .zero 5000 * 4
gp_cols:
    .zero 1000 * 4
gp_ptrs:
    .zero 1000 * 8
    .text
    .globl groupThePeople
groupThePeople:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # groupSizes
    movl %esi, %r13d  # n
    movq %rdx, %r14  # returnSize
    leaq gp_data(%rip), %rbp
    leaq gp_cols(%rip), %rbx
    leaq gp_ptrs(%rip), %r15
    xorl %r8d, %r8d  # 组数
    xorl %r9d, %r9d  # 数据写入位置
    xorl %r10d, %r10d  # 当前组的已填个数
    movl $1, %ecx  # 组大小 s
.LgroupThePeoplesizeloop:
    cmpl %r13d, %ecx
    jg .LgroupThePeopledone
    xorl %edx, %edx  # 人的下标
.LgroupThePeoplescan:
    cmpl %r13d, %edx
    jge .LgroupThePeoplenextsize
    movslq %edx, %rax
    cmpl %ecx, (%r12,%rax,4)
    jne .LgroupThePeoplescannext
    # 追加到当前组
    movslq %r9d, %rax
    movl %edx, (%rbp,%rax,4)
    incl %r9d
    incl %r10d
    cmpl %ecx, %r10d
    jne .LgroupThePeoplescannext
    # 当前组已满
    movslq %r8d, %rax
    movl %r9d, %esi
    subl %ecx, %esi
    movslq %esi, %rsi
    leaq (%rbp,%rsi,4), %r11
    movq %r11, (%r15,%rax,8)
    movl %ecx, (%rbx,%rax,4)
    incl %r8d
    xorl %r10d, %r10d
.LgroupThePeoplescannext:
    incl %edx
    jmp .LgroupThePeoplescan
.LgroupThePeoplenextsize:
    incl %ecx
    jmp .LgroupThePeoplesizeloop
.LgroupThePeopledone:
    movl %r8d, (%r14)
    movq %r15, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

