# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3317. Find the Number of Possible Ways for an Event
    # int numberOfWays(int n, int x, int y)
    # dp[j] = 把前 i 个表演者安排到恰好 j 个非空舞台（舞台有标号）的方案数：
    #   dp[j] = dp[j] * j + dp[j-1] * (x - j + 1)
    # 最终答案 = sum(dp[j] * y^j)。
    #
    # System V AMD64 ABI: rdi = n, esi = x, edx = y, 返回值 eax
    .bss
    .balign 4
t3317_dp:
    .zero 1005 * 4
    .text
    .globl numberOfWays
numberOfWays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movl %esi, %r13d  # x
    movl %edx, %r14d  # y
    movq $1000000007, %r15  # MOD
    leaq t3317_dp(%rip), %r8
    xorl %ecx, %ecx
.LnumberOfWaysclr:
    cmpl %r13d, %ecx
    jg .LnumberOfWaysinit
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LnumberOfWaysclr
.LnumberOfWaysinit:
    movl $1, (%r8)
    movl $1, %r9d  # i
.LnumberOfWaysi_loop:
    cmpl %r12d, %r9d
    jg .LnumberOfWayssum
    movl %r9d, %r10d
    cmpl %r13d, %r10d
    jle .LnumberOfWaysjm
    movl %r13d, %r10d
.LnumberOfWaysjm:
    movl %r10d, %ecx
.LnumberOfWaysj_loop:
    testl %ecx, %ecx
    jz .LnumberOfWaysnext_i
    movslq (%r8,%rcx,4), %rax
    imulq %rcx, %rax  # dp[j] * j
    movq %rax, %r11
    movslq -4(%r8,%rcx,4), %rax
    movl %r13d, %edx
    subl %ecx, %edx
    incl %edx  # x - j + 1
    imulq %rdx, %rax
    addq %r11, %rax
    xorl %edx, %edx
    divq %r15
    movl %edx, (%r8,%rcx,4)
    decl %ecx
    jmp .LnumberOfWaysj_loop
.LnumberOfWaysnext_i:
    cmpl $1, %r9d
    jne .LnumberOfWaysnozero
    movl $0, (%r8)  # i >= 1 时 f[i][0] = 0
.LnumberOfWaysnozero:
    incl %r9d
    jmp .LnumberOfWaysi_loop
.LnumberOfWayssum:
    xorq %r11, %r11  # ans
    movq $1, %r12  # power = y^j
    movl $1, %ecx
.LnumberOfWayssloop:
    cmpl %r13d, %ecx
    jg .LnumberOfWaysdone
    movq %r12, %rax
    imulq %r14, %rax
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r12  # power = power * y % MOD
    movslq (%r8,%rcx,4), %rax
    imulq %r12, %rax
    xorl %edx, %edx
    divq %r15
    addq %rdx, %r11
    movq %r11, %rax
    xorl %edx, %edx
    divq %r15
    movq %rdx, %r11  # ans %= MOD
    incl %ecx
    jmp .LnumberOfWayssloop
.LnumberOfWaysdone:
    movq %r11, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

