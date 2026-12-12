# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3578. Count Partitions With Max-Min Difference at Most K
    # int countPartitions(int *nums, int numsSize, int k)
    # dp[i] 表示前 i 个元素的分区方案数。最后一段的起点 j 必须满足
    # nums[j..i-1] 的 max-min <= k。用两个单调队列维护窗口最大值/最小值，
    # 滑出左边界 L，则 dp[i] = S[i-1] - S[L-1]（S 为 dp 的前缀和）。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .equ CP_MOD, 1000000007
    .bss
    .balign 4
cp_pref:
    .zero 100005 * 4
cp_maxq:
    .zero 100005 * 4
cp_minq:
    .zero 100005 * 4
    .text
    .globl countPartitions
countPartitions:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    leaq cp_pref(%rip), %r8
    leaq cp_maxq(%rip), %r9
    leaq cp_minq(%rip), %r10
    movl $1, (%r8)  # S[0] = dp[0] = 1
    xorl %ebx, %ebx  # 窗口左端点 L
    xorl %ebp, %ebp  # 最大队列头
    movl $0, (%rsp)  # 最大队列尾
    movl $0, 4(%rsp)  # 最小队列头
    movl $0, 8(%rsp)  # 最小队列尾
    movl $1, %r15d  # i
.LcountPartitionsloop:
    cmpl %r13d, %r15d
    jg .LcountPartitionsdone
    movl %r15d, %esi
    decl %esi  # r = i - 1
    movl (%r12,%rsi,4), %r11d
    # 最大单调队列
    movl (%rsp), %eax
.LcountPartitionsmax_pop:
    cmpl %ebp, %eax
    jle .LcountPartitionsmax_push
    movl -4(%r9,%rax,4), %edx
    cmpl %r11d, (%r12,%rdx,4)
    jg .LcountPartitionsmax_push
    decl %eax
    jmp .LcountPartitionsmax_pop
.LcountPartitionsmax_push:
    movl %esi, (%r9,%rax,4)
    incl %eax
    movl %eax, (%rsp)
    # 最小单调队列
    movl 8(%rsp), %eax
.LcountPartitionsmin_pop:
    cmpl 4(%rsp), %eax
    jle .LcountPartitionsmin_push
    movl -4(%r10,%rax,4), %edx
    cmpl %r11d, (%r12,%rdx,4)
    jl .LcountPartitionsmin_push
    decl %eax
    jmp .LcountPartitionsmin_pop
.LcountPartitionsmin_push:
    movl %esi, (%r10,%rax,4)
    incl %eax
    movl %eax, 8(%rsp)
.LcountPartitionsshrink:
    cmpl (%rsp), %ebp
    jge .LcountPartitionsshrink_done
    movl 4(%rsp), %eax
    cmpl 8(%rsp), %eax
    jge .LcountPartitionsshrink_done
    movl (%r9,%rbp,4), %eax
    movl (%r12,%rax,4), %ecx
    movl 4(%rsp), %eax
    movl (%r10,%rax,4), %edx
    movl (%r12,%rdx,4), %edx
    subl %edx, %ecx
    cmpl %r14d, %ecx
    jle .LcountPartitionsshrink_done
    incl %ebx
.LcountPartitionspop_max:
    cmpl (%rsp), %ebp
    jge .LcountPartitionspop_min
    movl (%r9,%rbp,4), %eax
    cmpl %ebx, %eax
    jge .LcountPartitionspop_min
    incl %ebp
    jmp .LcountPartitionspop_max
.LcountPartitionspop_min:
    movl 4(%rsp), %eax
    cmpl 8(%rsp), %eax
    jge .LcountPartitionsshrink
    movl (%r10,%rax,4), %edx
    cmpl %ebx, %edx
    jge .LcountPartitionsshrink
    incl 4(%rsp)
    jmp .LcountPartitionspop_min
.LcountPartitionsshrink_done:
    movl -4(%r8,%r15,4), %eax  # S[i-1]
    testl %ebx, %ebx
    jz .LcountPartitionsno_sub
    movl -4(%r8,%rbx,4), %edx  # S[L-1]
    subl %edx, %eax
    jns .LcountPartitionsno_sub
    addl $1000000007, %eax
    jmp .LcountPartitionsno_sub
.LcountPartitionsno_sub:
    movl -4(%r8,%r15,4), %edx
    addl %eax, %edx
    cmpl $1000000007, %edx
    jl .LcountPartitionsstore_s
    subl $1000000007, %edx
.LcountPartitionsstore_s:
    movl %edx, (%r8,%r15,4)
    incl %r15d
    jmp .LcountPartitionsloop
.LcountPartitionsdone:
    movl (%r8,%r13,4), %eax
    movl -4(%r8,%r13,4), %edx
    subl %edx, %eax
    jns .LcountPartitionsret
    addl $1000000007, %eax
.LcountPartitionsret:
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

