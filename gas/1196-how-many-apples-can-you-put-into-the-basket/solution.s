# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1196. How Many Apples Can You Put into the Basket
    # int maxNumberOfApples(int *arr, int arrSize)
    # 贪心：升序排序后从小到大装，直到总重超过 5000 为止。
    #
    # System V AMD64 ABI: rdi = arr, esi = arrSize
    .text
    .globl maxNumberOfApples
maxNumberOfApples:
    # 插入排序（数据量小）
    xorl %ecx, %ecx
.LmaxNumberOfApplesouter:
    incl %ecx
    cmpl %esi, %ecx
    jge .LmaxNumberOfApplesgreedy
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx  # key
    movl %ecx, %r8d
.LmaxNumberOfApplesshift:
    testl %r8d, %r8d
    jz .LmaxNumberOfApplesplace
    movl %r8d, %eax
    decl %eax
    movslq %eax, %r9
    movl (%rdi,%r9,4), %r10d
    cmpl %edx, %r10d
    jle .LmaxNumberOfApplesplace
    movslq %r8d, %r9
    movl %r10d, (%rdi,%r9,4)
    decl %r8d
    jmp .LmaxNumberOfApplesshift
.LmaxNumberOfApplesplace:
    movslq %r8d, %r9
    movl %edx, (%rdi,%r9,4)
    jmp .LmaxNumberOfApplesouter
.LmaxNumberOfApplesgreedy:
    xorl %ecx, %ecx  # 下标
    xorl %r8d, %r8d  # 累计重量
    xorl %r9d, %r9d  # 个数
.LmaxNumberOfApplesloop:
    cmpl %esi, %ecx
    jge .LmaxNumberOfApplesdone
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    addl %edx, %r8d
    cmpl $5000, %r8d
    jg .LmaxNumberOfApplesdone
    incl %r9d
    incl %ecx
    jmp .LmaxNumberOfApplesloop
.LmaxNumberOfApplesdone:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

