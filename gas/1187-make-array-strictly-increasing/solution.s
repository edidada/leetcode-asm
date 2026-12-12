# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1187. Make Array Strictly Increasing
    # int makeArrayIncreasing(int* arr1, int n1, int* arr2, int n2)
    #
    # 替换只能用 arr2 里的值。把所有可能出现过的值（arr1 与 arr2 的元素）
    # 排序去重作为候选值域 vals，并给每个值标记「是否来自 arr2」。
    #
    # dp[v] = 处理到当前位置、且当前取值为 vals[v] 时的最少替换次数。
    # 转移要求严格递增，用前缀最小值 pre[v] = min(dp[0..v-1])：
    #   vals[v] == arr1[i]  -> 保留原值，代价 0
    #   vals[v] 在 arr2 里   -> 替换成它，代价 1
    #   否则                -> 不可取
    .bss
    .balign 4
msi_vals:
    .zero 4005 * 4
msi_dp:
    .zero 4005 * 4
msi_pre:
    .zero 4005 * 4
msi_b:
    .zero 2005 * 4
msi_flag:
    .zero 4005 * 1
    .text
    .globl makeArrayIncreasing
makeArrayIncreasing:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, (%rsp)
    movq %rcx, 8(%rsp)
    leaq msi_vals(%rip), %r13
    xorl %ebp, %ebp
    xorl %ecx, %ecx
.LmakeArrayIncreasingcp1:
    cmpl %r12d, %ecx
    jge .LmakeArrayIncreasingcp2
    movslq %ecx, %r10
    movl (%rbx,%r10,4), %eax
    movslq %ebp, %r10
    movl %eax, (%r13,%r10,4)
    incl %ebp
    incl %ecx
    jmp .LmakeArrayIncreasingcp1
.LmakeArrayIncreasingcp2:
    movq (%rsp), %rdx
    movl 8(%rsp), %ecx
    xorl %eax, %eax
.LmakeArrayIncreasingcp3:
    cmpl %ecx, %eax
    jge .LmakeArrayIncreasingcpd
    movslq %eax, %r10
    movl (%rdx,%r10,4), %r11d
    movslq %ebp, %r10
    movl %r11d, (%r13,%r10,4)
    incl %ebp
    incl %eax
    jmp .LmakeArrayIncreasingcp3
.LmakeArrayIncreasingcpd:
    # 排序 vals（插入排序）
    movl $1, %ecx
.LmakeArrayIncreasingsi:
    cmpl %ebp, %ecx
    jge .LmakeArrayIncreasingsid
    movslq %ecx, %r10
    movl (%r13,%r10,4), %edx
    movl %ecx, %r8d
.LmakeArrayIncreasingsh:
    testl %r8d, %r8d
    jle .LmakeArrayIncreasingshd
    movslq %r8d, %r10
    movl -4(%r13,%r10,4), %r9d
    cmpl %edx, %r9d
    jle .LmakeArrayIncreasingshd
    movl %r9d, (%r13,%r10,4)
    decl %r8d
    jmp .LmakeArrayIncreasingsh
.LmakeArrayIncreasingshd:
    movslq %r8d, %r10
    movl %edx, (%r13,%r10,4)
    incl %ecx
    jmp .LmakeArrayIncreasingsi
.LmakeArrayIncreasingsid:
    # 去重
    xorl %ecx, %ecx
    xorl %edx, %edx
.LmakeArrayIncreasingdd:
    cmpl %ebp, %ecx
    jge .LmakeArrayIncreasingddd
    movslq %ecx, %r10
    movl (%r13,%r10,4), %r8d
    testl %edx, %edx
    jz .LmakeArrayIncreasingkeep
    movslq %edx, %r10
    cmpl -4(%r13,%r10,4), %r8d
    je .LmakeArrayIncreasingdn
.LmakeArrayIncreasingkeep:
    movslq %edx, %r10
    movl %r8d, (%r13,%r10,4)
    incl %edx
.LmakeArrayIncreasingdn:
    incl %ecx
    jmp .LmakeArrayIncreasingdd
.LmakeArrayIncreasingddd:
    movl %edx, %r14d
    # 把 arr2 单独排序去重放进 msi_b
    leaq msi_b(%rip), %r11
    movq (%rsp), %rdx
    movl 8(%rsp), %ecx
    xorl %eax, %eax
.LmakeArrayIncreasingbcp:
    cmpl %ecx, %eax
    jge .LmakeArrayIncreasingbcpd
    movslq %eax, %r10
    movl (%rdx,%r10,4), %r9d
    movl %r9d, (%r11,%r10,4)
    incl %eax
    jmp .LmakeArrayIncreasingbcp
.LmakeArrayIncreasingbcpd:
    movl 8(%rsp), %ebp
    movl $1, %ecx
.LmakeArrayIncreasingbsi:
    cmpl %ebp, %ecx
    jge .LmakeArrayIncreasingbsid
    movslq %ecx, %r10
    movl (%r11,%r10,4), %edx
    movl %ecx, %r8d
.LmakeArrayIncreasingbsh:
    testl %r8d, %r8d
    jle .LmakeArrayIncreasingbshd
    movslq %r8d, %r10
    movl -4(%r11,%r10,4), %r9d
    cmpl %edx, %r9d
    jle .LmakeArrayIncreasingbshd
    movl %r9d, (%r11,%r10,4)
    decl %r8d
    jmp .LmakeArrayIncreasingbsh
.LmakeArrayIncreasingbshd:
    movslq %r8d, %r10
    movl %edx, (%r11,%r10,4)
    incl %ecx
    jmp .LmakeArrayIncreasingbsi
.LmakeArrayIncreasingbsid:
    xorl %ecx, %ecx
    xorl %edx, %edx
.LmakeArrayIncreasingbdd:
    cmpl %ebp, %ecx
    jge .LmakeArrayIncreasingbddd
    movslq %ecx, %r10
    movl (%r11,%r10,4), %r8d
    testl %edx, %edx
    jz .LmakeArrayIncreasingbkeep
    movslq %edx, %r10
    cmpl -4(%r11,%r10,4), %r8d
    je .LmakeArrayIncreasingbdn
.LmakeArrayIncreasingbkeep:
    movslq %edx, %r10
    movl %r8d, (%r11,%r10,4)
    incl %edx
.LmakeArrayIncreasingbdn:
    incl %ecx
    jmp .LmakeArrayIncreasingbdd
.LmakeArrayIncreasingbddd:
    movl %edx, 16(%rsp)  # nb
    # 标记每个候选值是否来自 arr2
    leaq msi_flag(%rip), %r15
    xorl %edx, %edx
.LmakeArrayIncreasingfv:
    cmpl %r14d, %edx
    jge .LmakeArrayIncreasingfvd
    movslq %edx, %r10
    movl (%r13,%r10,4), %eax
    xorl %ecx, %ecx
    movl 16(%rsp), %r8d
.LmakeArrayIncreasingfb:
    cmpl %r8d, %ecx
    jge .LmakeArrayIncreasingfnf
    movl %ecx, %r9d
    addl %r8d, %r9d
    sarl $1, %r9d
    movslq %r9d, %r10
    leaq msi_b(%rip), %r11
    movl (%r11,%r10,4), %r11d
    cmpl %eax, %r11d
    je .LmakeArrayIncreasingfnd
    jl .LmakeArrayIncreasingfbl
    movl %r9d, %r8d
    jmp .LmakeArrayIncreasingfb
.LmakeArrayIncreasingfbl:
    leal 1(%r9d), %ecx
    jmp .LmakeArrayIncreasingfb
.LmakeArrayIncreasingfnd:
    movslq %edx, %r10
    movb $1, (%r15,%r10,1)
    incl %edx
    jmp .LmakeArrayIncreasingfv
.LmakeArrayIncreasingfnf:
    movslq %edx, %r10
    movb $0, (%r15,%r10,1)
    incl %edx
    jmp .LmakeArrayIncreasingfv
.LmakeArrayIncreasingfvd:
    # dp 初始化：只有 vals[v] == arr1[0] 可零代价，其余无穷
    leaq msi_dp(%rip), %r15
    movl (%rbx), %eax
    xorl %edx, %edx
    leaq msi_flag(%rip), %r8
.LmakeArrayIncreasinginit:
    cmpl %r14d, %edx
    jge .LmakeArrayIncreasinginitd
    movslq %edx, %r10
    movl $0, %ecx
    cmpl %eax, (%r13,%r10,4)
    je .LmakeArrayIncreasinginitn
    movl $1000000000, %ecx
    cmpb $0, (%r8,%r10,1)
    je .LmakeArrayIncreasinginitn
    movl $1, %ecx
.LmakeArrayIncreasinginitn:
    movl %ecx, (%r15,%r10,4)
    incl %edx
    jmp .LmakeArrayIncreasinginit
.LmakeArrayIncreasinginitd:
    leaq msi_pre(%rip), %r11
    leaq msi_flag(%rip), %rax
    movq %rax, 24(%rsp)
    movl $1, %ebp
.LmakeArrayIncreasingrow:
    cmpl %r12d, %ebp
    jge .LmakeArrayIncreasingrowd
    # pre[v] = min(dp[0..v-1])，pre[0] 视为无穷
    movl $1000000000, %r9d
    xorl %edx, %edx
.LmakeArrayIncreasingpm:
    cmpl %r14d, %edx
    jge .LmakeArrayIncreasingpmd
    movslq %edx, %r10
    movl %r9d, (%r11,%r10,4)
    movl (%r15,%r10,4), %eax
    cmpl %r9d, %eax
    jge .LmakeArrayIncreasingpmn
    movl %eax, %r9d
.LmakeArrayIncreasingpmn:
    incl %edx
    jmp .LmakeArrayIncreasingpm
.LmakeArrayIncreasingpmd:
    movslq %ebp, %r10
    movl (%rbx,%r10,4), %r9d
    movq 24(%rsp), %r8
    # 逐值转移
    xorl %edx, %edx
.LmakeArrayIncreasingnd:
    cmpl %r14d, %edx
    jge .LmakeArrayIncreasingndd
    movslq %edx, %r10
    movl (%r11,%r10,4), %ecx
    movl $1000000000, %eax
    cmpl %r9d, (%r13,%r10,4)
    jne .LmakeArrayIncreasingnrepl
    movl %ecx, %eax
    jmp .LmakeArrayIncreasingnst
.LmakeArrayIncreasingnrepl:
    cmpb $0, (%r8,%r10,1)
    je .LmakeArrayIncreasingnst
    movl %ecx, %eax
    incl %eax
.LmakeArrayIncreasingnst:
    movl %eax, (%r15,%r10,4)
    incl %edx
    jmp .LmakeArrayIncreasingnd
.LmakeArrayIncreasingndd:
    incl %ebp
    jmp .LmakeArrayIncreasingrow
.LmakeArrayIncreasingrowd:
    xorl %eax, %eax
    movl $1000000000, %ecx
    xorl %edx, %edx
.LmakeArrayIncreasingmn:
    cmpl %r14d, %edx
    jge .LmakeArrayIncreasingmnd
    movslq %edx, %r10
    movl (%r15,%r10,4), %r10d
    cmpl %ecx, %r10d
    jge .LmakeArrayIncreasingmnn
    movl %r10d, %ecx
.LmakeArrayIncreasingmnn:
    incl %edx
    jmp .LmakeArrayIncreasingmn
.LmakeArrayIncreasingmnd:
    movl %ecx, %eax
    cmpl $1000000000, %eax
    jl .LmakeArrayIncreasingfin
    movl $-1, %eax
.LmakeArrayIncreasingfin:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

