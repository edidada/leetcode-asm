# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3640. Trionic Array II
    # long long maxSumTrionic(int *nums, int numsSize)
    # 求最大和的“递增-递减-递增”子数组。
    #
    # dp1[i]：以 i 开头、长度至少 2 的最大严格递增子数组和
    # dp2[i]：以 i 结尾、长度至少 2 的最大严格递增子数组和
    # 枚举每一段极长严格递减区间 [i, j]（i 是峰、j 是谷），
    # 候选值 = dp2[i] + dp1[j] - nums[i] - nums[j] + sum(nums[i..j])。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .equ NEG, 0xC000000000000000
    .bss
    .balign 8
dp1:
    .zero 100005 * 8
dp2:
    .zero 100005 * 8
    .text
    .globl maxSumTrionic
maxSumTrionic:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %esi, %r12d  # n
    movq %rdi, %r13  # nums
    leaq dp1(%rip), %r14
    leaq dp2(%rip), %r15
    # 边界哨兵：dp1[n-1]、dp2[0] 不可能构成递增段
    movq $13835058055282163712, %rax
    movl %r12d, %ecx
    decl %ecx
    movslq %ecx, %rcx
    movq %rax, (%r14,%rcx,8)
    movq %rax, (%r15)
    # dp1：从右往左
    movl %r12d, %ecx
    subl $2, %ecx
.LmaxSumTrionicdp1_loop:
    testl %ecx, %ecx
    js .LmaxSumTrionicdp1_done
    movl (%r13,%rcx,4), %eax
    movl 4(%r13,%rcx,4), %edx
    cmpl %eax, %edx
    jle .LmaxSumTrionicdp1_neg
    movq 8(%r14,%rcx,8), %r8  # dp1[i+1]
    movslq %eax, %rax
    movslq %edx, %rdx
    cmpq %r8, %rdx
    jge .LmaxSumTrionicdp1_max
    movq %r8, %rdx
.LmaxSumTrionicdp1_max:
    addq %rdx, %rax
    movq %rax, (%r14,%rcx,8)
    jmp .LmaxSumTrionicdp1_next
.LmaxSumTrionicdp1_neg:
    movq $13835058055282163712, %rax
    movq %rax, (%r14,%rcx,8)
.LmaxSumTrionicdp1_next:
    decl %ecx
    jmp .LmaxSumTrionicdp1_loop
.LmaxSumTrionicdp1_done:
    # dp2：从左往右
    movl $1, %ecx
.LmaxSumTrionicdp2_loop:
    cmpl %r12d, %ecx
    jge .LmaxSumTrionicdp2_done
    movl (%r13,%rcx,4), %eax
    movl -4(%r13,%rcx,4), %edx
    cmpl %edx, %eax
    jle .LmaxSumTrionicdp2_neg
    movq -8(%r15,%rcx,8), %r8  # dp2[i-1]
    movslq %eax, %rax
    movslq %edx, %rdx
    cmpq %r8, %rdx
    jge .LmaxSumTrionicdp2_max
    movq %r8, %rdx
.LmaxSumTrionicdp2_max:
    addq %rdx, %rax
    movq %rax, (%r15,%rcx,8)
    jmp .LmaxSumTrionicdp2_next
.LmaxSumTrionicdp2_neg:
    movq $13835058055282163712, %rax
    movq %rax, (%r15,%rcx,8)
.LmaxSumTrionicdp2_next:
    incl %ecx
    jmp .LmaxSumTrionicdp2_loop
.LmaxSumTrionicdp2_done:
    movq $13835058055282163712, %rax
    movq %rax, (%rsp)  # 答案
    movl $1, %ecx  # 峰 i
.LmaxSumTrionicrun_loop:
    leal -2(%r12), %eax
    cmpl %eax, %ecx
    jg .LmaxSumTrionicfin
    movl (%r13,%rcx,4), %eax
    cmpl 4(%r13,%rcx,4), %eax
    jle .LmaxSumTrionicrun_next
    # 极长递减区间 [i, j]
    movslq %eax, %rax
    movq %rax, 8(%rsp)  # s = nums[i]
    movl %ecx, %edx  # j = i
.LmaxSumTrionicdesc_loop:
    leal -1(%r12), %eax
    cmpl %eax, %edx
    jge .LmaxSumTrionicdesc_done
    movl (%r13,%rdx,4), %eax
    cmpl 4(%r13,%rdx,4), %eax
    jle .LmaxSumTrionicdesc_done
    incl %edx
    movslq (%r13,%rdx,4), %rax
    addq %rax, 8(%rsp)
    jmp .LmaxSumTrionicdesc_loop
.LmaxSumTrionicdesc_done:
    # 谷必须还能向右递增：j <= n-2
    leal -1(%r12), %eax
    cmpl %eax, %edx
    jge .LmaxSumTrionicadvance
    # dp2[i] 与 dp1[j] 都必须存在
    movq (%r15,%rcx,8), %rax
    movq $13835058055282163712, %r8
    cmpq %r8, %rax
    je .LmaxSumTrionicadvance
    movq (%r14,%rdx,8), %rax
    cmpq %r8, %rax
    je .LmaxSumTrionicadvance
    # cand = dp2[i] + dp1[j] - nums[i] - nums[j] + s
    addq (%r15,%rcx,8), %rax
    movslq (%r13,%rcx,4), %r8
    subq %r8, %rax
    movslq (%r13,%rdx,4), %r8
    subq %r8, %rax
    addq 8(%rsp), %rax
    cmpq (%rsp), %rax
    jle .LmaxSumTrionicadvance
    movq %rax, (%rsp)
.LmaxSumTrionicadvance:
    leal 1(%rdx), %ecx
    jmp .LmaxSumTrionicrun_loop
.LmaxSumTrionicrun_next:
    incl %ecx
    jmp .LmaxSumTrionicrun_loop
.LmaxSumTrionicfin:
    movq (%rsp), %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

