# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2172. Maximum AND Sum of Array
    # int maximumANDSum(int* nums, int numsSize, int numSlots)
    #
    # 每个槽位最多放 2 个数，三进制状态压缩 DP：
    # 状态 s 的第 j 位三进制数字表示槽位 j+1 里放了几个数。
    .bss
dp2172:
    .zero 19683 * 4
pw32172:
    .zero 12 * 4
digs:
    .zero 12 * 4
s32:
    .zero 1 * 4
mx32:
    .zero 1 * 4
    .text
    .globl maximumANDSum
maximumANDSum:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # nums
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    # 3 的幂
    movl $1, %ecx
    xorl %edx, %edx
    leaq pw32172(%rip), %rsi
.LmaximumANDSump3:
    cmpl %r13d, %edx
    jge .LmaximumANDSump3d
    movslq %edx, %rax
    movl %ecx, (%rsi,%rax,4)
    imull $3, %ecx
    incl %edx
    jmp .LmaximumANDSump3
.LmaximumANDSump3d:
    movl %ecx, %r14d  # states = 3^k
    # dp 置 -1
    leaq dp2172(%rip), %rdi
    xorl %edx, %edx
.LmaximumANDSumz:
    cmpl %r14d, %edx
    jge .LmaximumANDSumzd
    movslq %edx, %rax
    movl $-1, (%rdi,%rax,4)
    incl %edx
    jmp .LmaximumANDSumz
.LmaximumANDSumzd:
    movl $0, (%rdi)
    movl $0, s32(%rip)
.LmaximumANDSumsl:
    movl s32(%rip), %eax
    cmpl %r14d, %eax
    jge .LmaximumANDSumsd
    leaq dp2172(%rip), %rdi
    movslq %eax, %rsi
    movl (%rdi,%rsi,4), %r15d  # dp[s]
    testl %r15d, %r15d
    js .LmaximumANDSumnexts
    # 拆三进制位
    movl %eax, %ecx
    xorl %r8d, %r8d  # 已放数量
    xorl %r9d, %r9d
    leaq digs(%rip), %r10
.LmaximumANDSumd1:
    cmpl %r13d, %r9d
    jge .LmaximumANDSumd1d
    movl %ecx, %eax
    xorl %edx, %edx
    movl $3, %r11d
    divl %r11d
    movl %eax, %ecx
    movslq %r9d, %rax
    movl %edx, (%r10,%rax,4)
    addl %edx, %r8d
    incl %r9d
    jmp .LmaximumANDSumd1
.LmaximumANDSumd1d:
    cmpl %r12d, %r8d
    jge .LmaximumANDSumnexts
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %r11d  # v = nums[cnt]
    xorl %r9d, %r9d
.LmaximumANDSumd2:
    cmpl %r13d, %r9d
    jge .LmaximumANDSumnexts
    leaq digs(%rip), %r10
    movslq %r9d, %rax
    cmpl $2, (%r10,%rax,4)
    jge .LmaximumANDSumsk
    movl %r9d, %ecx
    incl %ecx  # 槽位值 j+1
    andl %r11d, %ecx
    addl %r15d, %ecx  # 候选值
    movl s32(%rip), %eax
    leaq pw32172(%rip), %rdx
    movslq %r9d, %rsi
    addl (%rdx,%rsi,4), %eax  # ns
    movslq %eax, %rdx
    leaq dp2172(%rip), %rsi
    cmpl (%rsi,%rdx,4), %ecx
    jle .LmaximumANDSumsk
    movl %ecx, (%rsi,%rdx,4)
.LmaximumANDSumsk:
    incl %r9d
    jmp .LmaximumANDSumd2
.LmaximumANDSumnexts:
    incl s32(%rip)
    jmp .LmaximumANDSumsl
.LmaximumANDSumsd:
    # 取位数和等于 n 的最大值
    movl $0, mx32(%rip)
    xorl %r8d, %r8d  # s
.LmaximumANDSumfl:
    cmpl %r14d, %r8d
    jge .LmaximumANDSumfd
    movl %r8d, %ecx
    xorl %r9d, %r9d  # 位和
    xorl %r10d, %r10d
.LmaximumANDSumfd1:
    cmpl %r13d, %r10d
    jge .LmaximumANDSumfd1d
    movl %ecx, %eax
    xorl %edx, %edx
    movl $3, %r11d
    divl %r11d
    movl %eax, %ecx
    addl %edx, %r9d
    incl %r10d
    jmp .LmaximumANDSumfd1
.LmaximumANDSumfd1d:
    cmpl %r12d, %r9d
    jne .LmaximumANDSumfnext
    leaq dp2172(%rip), %rdi
    movslq %r8d, %rax
    movl (%rdi,%rax,4), %eax
    cmpl mx32(%rip), %eax
    jle .LmaximumANDSumfnext
    movl %eax, mx32(%rip)
.LmaximumANDSumfnext:
    incl %r8d
    jmp .LmaximumANDSumfl
.LmaximumANDSumfd:
    movl mx32(%rip), %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

