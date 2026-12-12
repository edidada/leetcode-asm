# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3589. Count Prime-Gap Balanced Subarrays
    # int primeSubarray(int *nums, int numsSize, int k)
    # 滑动窗口 + 两个单调队列维护窗口中质数的最大值和最小值。
    # 当最大值 - 最小值 > k 时右移左边界。对每个右端点 r，记最近两个质数
    # 下标为 prev1（最近）和 prev2（次近）；所有起点 s ∈ [L, prev2] 都能
    # 保证窗口内至少有两个质数，故贡献 prev2 - L + 1。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .equ PGS_MAX, 50005
    .bss
    .balign 4
pq_sieve:
    .zero 50005 * 1
    .text
    .globl primeSubarray
primeSubarray:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    leaq pq_sieve(%rip), %r11
    xorl %ecx, %ecx
.LprimeSubarrayset_one:
    movb $1, (%r11,%rcx,1)
    incl %ecx
    cmpl $50005, %ecx
    jl .LprimeSubarrayset_one
    movb $0, (%r11)
    movb $0, 1(%r11)
    movl $2, %ecx
.LprimeSubarraysieve_outer:
    cmpl $224, %ecx
    jge .LprimeSubarraysieve_done
    cmpb $0, (%r11,%rcx,1)
    je .LprimeSubarraysieve_next
    movl %ecx, %eax
    imull %ecx, %eax
.LprimeSubarraymark:
    cmpl $50000, %eax
    jg .LprimeSubarraysieve_next
    movb $0, (%r11,%rax,1)
    addl %ecx, %eax
    jmp .LprimeSubarraymark
.LprimeSubarraysieve_next:
    incl %ecx
    jmp .LprimeSubarraysieve_outer
.LprimeSubarraysieve_done:
    leaq pgs_maxq(%rip), %r9
    leaq pgs_minq(%rip), %r10
    xorl %ebx, %ebx  # 左边界 L
    xorl %ebp, %ebp  # 最大队列头
    movl $0, (%rsp)  # 最大队列尾
    movl $0, 4(%rsp)  # 最小队列头
    movl $0, 8(%rsp)  # 最小队列尾
    movl $-1, 12(%rsp)  # prev1
    movl $-1, 16(%rsp)  # prev2
    movl $0, 20(%rsp)  # 答案
    xorl %r15d, %r15d  # r
.LprimeSubarrayloop:
    cmpl %r13d, %r15d
    jge .LprimeSubarraydone
    movl (%r12,%r15,4), %eax
    cmpb $0, (%r11,%rax,1)
    je .LprimeSubarraynot_prime
    # 最大单调队列（按质数值递减）
    movl (%rsp), %r8d
.LprimeSubarraymax_pop:
    cmpl %ebp, %r8d
    jle .LprimeSubarraymax_push
    movl -4(%r9,%r8,4), %edx
    cmpl %eax, (%r12,%rdx,4)
    jg .LprimeSubarraymax_push
    decl %r8d
    jmp .LprimeSubarraymax_pop
.LprimeSubarraymax_push:
    movl %r15d, (%r9,%r8,4)
    incl %r8d
    movl %r8d, (%rsp)
    # 最小单调队列（按质数值递增）
    movl 8(%rsp), %r8d
.LprimeSubarraymin_pop:
    cmpl 4(%rsp), %r8d
    jle .LprimeSubarraymin_push
    movl -4(%r10,%r8,4), %edx
    cmpl %eax, (%r12,%rdx,4)
    jl .LprimeSubarraymin_push
    decl %r8d
    jmp .LprimeSubarraymin_pop
.LprimeSubarraymin_push:
    movl %r15d, (%r10,%r8,4)
    incl %r8d
    movl %r8d, 8(%rsp)
    movl 12(%rsp), %eax
    movl %eax, 16(%rsp)
    movl %r15d, 12(%rsp)
.LprimeSubarraynot_prime:
    # 收缩到窗口中质数极差 <= k
.LprimeSubarrayshrink:
    cmpl (%rsp), %ebp
    jge .LprimeSubarrayshrink_done
    movl 4(%rsp), %eax
    cmpl 8(%rsp), %eax
    jge .LprimeSubarrayshrink_done
    movl (%r9,%rbp,4), %eax
    movl (%r12,%rax,4), %ecx
    movl 4(%rsp), %eax
    movl (%r10,%rax,4), %edx
    movl (%r12,%rdx,4), %edx
    subl %edx, %ecx
    cmpl %r14d, %ecx
    jle .LprimeSubarrayshrink_done
    incl %ebx
.LprimeSubarraypop_max:
    cmpl (%rsp), %ebp
    jge .LprimeSubarraypop_min
    movl (%r9,%rbp,4), %eax
    cmpl %ebx, %eax
    jge .LprimeSubarraypop_min
    incl %ebp
    jmp .LprimeSubarraypop_max
.LprimeSubarraypop_min:
    movl 4(%rsp), %eax
    cmpl 8(%rsp), %eax
    jge .LprimeSubarrayshrink
    movl (%r10,%rax,4), %edx
    cmpl %ebx, %edx
    jge .LprimeSubarrayshrink
    incl 4(%rsp)
    jmp .LprimeSubarraypop_min
.LprimeSubarrayshrink_done:
    movl 16(%rsp), %eax  # prev2
    subl %ebx, %eax
    incl %eax
    jle .LprimeSubarrayno_count
    addl %eax, 20(%rsp)
.LprimeSubarrayno_count:
    incl %r15d
    jmp .LprimeSubarrayloop
.LprimeSubarraydone:
    movl 20(%rsp), %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .bss
    .balign 4
pgs_maxq:
    .zero 50005 * 4
pgs_minq:
    .zero 50005 * 4
    .section .note.GNU-stack,"",@progbits

