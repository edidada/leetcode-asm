# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3312. Sorted GCD Pair Queries
    # int *gcdValues(int *nums, int numsSize, int *queries, int queriesSize, int *returnSize)
    # 统计每个 d 的倍数出现次数 cnt[d]，则 gcd 恰为 d 的数对数为
    #   C(cnt[d], 2) - sum_{k>=2} exact[k*d]
    # 从大到小计算后做前缀和，每个查询二分出最小的 d 使前缀和 > query。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
    #                     ecx = queriesSize, r8 = returnSize
    .bss
    .balign 8
t3312_freq:
    .zero 100001 * 8
t3312_cnt:
    .zero 100001 * 8
t3312_res:
    .zero 100005 * 4
    .text
    .globl gcdValues
gcdValues:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # numsSize
    movq %rdx, %r14  # queries
    movl %ecx, %r15d  # queriesSize
    movq %r8, %rbx  # returnSize
    # 清空静态状态/输出缓冲
    leaq t3312_freq(%rip), %rdi
    xorl %eax, %eax
    movl $100001, %ecx
    rep stosq
    leaq t3312_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $100001, %ecx
    rep stosq
    leaq t3312_res(%rip), %rdi
    xorl %eax, %eax
    movl %r15d, %ecx
    rep stosl
    # 频率统计
    leaq t3312_freq(%rip), %rbp
    xorl %ecx, %ecx
.LgcdValuesfill:
    cmpl %r13d, %ecx
    jge .LgcdValuesdesc
    movslq (%r12,%rcx,4), %rax
    incq (%rbp,%rax,8)
    incl %ecx
    jmp .LgcdValuesfill
    # 从大到小计算 gcd 恰为 d 的数对数
.LgcdValuesdesc:
    leaq t3312_cnt(%rip), %r9
    movl $100000, %ecx
.LgcdValuesdloop:
    testl %ecx, %ecx
    jle .LgcdValuesprefix
    xorl %edx, %edx  # cnt[d]
    movl %ecx, %eax
.LgcdValuesmsum:
    cmpl $100000, %eax
    jg .LgcdValuesmsum_done
    addq (%rbp,%rax,8), %rdx
    addl %ecx, %eax
    jmp .LgcdValuesmsum
.LgcdValuesmsum_done:
    movq %rdx, %rax
    imulq %rdx, %rax
    subq %rdx, %rax
    shrq $1, %rax  # C(cnt, 2)
    leal (,%rcx,2), %esi
.LgcdValuessubloop:
    cmpl $100000, %esi
    jg .LgcdValuesstore
    subq (%r9,%rsi,8), %rax
    addl %ecx, %esi
    jmp .LgcdValuessubloop
.LgcdValuesstore:
    movq %rax, (%r9,%rcx,8)
    decl %ecx
    jmp .LgcdValuesdloop
    # 前缀和
.LgcdValuesprefix:
    movl $1, %ecx
    xorq %rax, %rax
.LgcdValuesploop:
    cmpl $100000, %ecx
    jg .LgcdValuesanswers
    addq (%r9,%rcx,8), %rax
    movq %rax, (%r9,%rcx,8)
    incl %ecx
    jmp .LgcdValuesploop
    # 每个查询二分答案
.LgcdValuesanswers:
    leaq t3312_res(%rip), %r10
    xorl %ecx, %ecx
.LgcdValuesqloop:
    cmpl %r15d, %ecx
    jge .LgcdValuesdone
    movslq (%r14,%rcx,4), %rdx
    movl $1, %eax
    movl $100001, %esi
.LgcdValuesqbs:
    cmpl %esi, %eax
    jge .LgcdValuesqfound
    leal (%rax,%rsi,1), %edi
    shrl $1, %edi
    cmpq %rdx, (%r9,%rdi,8)
    jle .LgcdValuesgo_right
    movl %edi, %esi
    jmp .LgcdValuesqbs
.LgcdValuesgo_right:
    leal 1(%rdi), %eax
    jmp .LgcdValuesqbs
.LgcdValuesqfound:
    movl %eax, (%r10,%rcx,4)
    incl %ecx
    jmp .LgcdValuesqloop
.LgcdValuesdone:
    movl %r15d, (%rbx)
    movq %r10, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

