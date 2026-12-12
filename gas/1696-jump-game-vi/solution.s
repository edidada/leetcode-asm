# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1696. Jump Game VI
    # int maxResult(int* nums, int numsSize, int k)
    #
    # dp[i] = nums[i] + max(dp[j]), j ∈ [i-k, i-1]；这里用 O(n·k) 直接扫描。
    .bss
dp96:
    .zero 100005 * 8
    .text
    .globl maxResult
maxResult:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # nums
    movl %esi, %r12d  # n
    movslq %edx, %r13  # k
    movslq (%rbx), %rax
    leaq dp96(%rip), %r14
    movq %rax, (%r14)  # dp[0] = nums[0]
    movl $1, %ecx
.LmaxResulti:
    cmpl %r12d, %ecx
    jge .LmaxResultid
    # 窗口左端
    movl %ecx, %r15d
    subl %r13d, %r15d  # i-k
    testl %r15d, %r15d
    jns .LmaxResultlo
    xorl %r15d, %r15d
.LmaxResultlo:
    # 求窗口内最大值
    movq $-9223372036854775807, %rbp
    movl %r15d, %edx
.LmaxResultj:
    cmpl %ecx, %edx
    jge .LmaxResultjd
    movslq %edx, %rax
    movq (%r14,%rax,8), %rax
    cmpq %rbp, %rax
    jle .LmaxResultjn
    movq %rax, %rbp
.LmaxResultjn:
    incl %edx
    jmp .LmaxResultj
.LmaxResultjd:
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %rdx
    addq %rdx, %rbp
    movq %rbp, (%r14,%rax,8)
    incl %ecx
    jmp .LmaxResulti
.LmaxResultid:
    movl %r12d, %eax
    decl %eax
    cdqe 
    movq (%r14,%rax,8), %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

