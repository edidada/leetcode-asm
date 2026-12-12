# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3334. Find the Maximum Factor Score of Array
    # long long maxScore(int *nums, int numsSize)
    # 枚举删除哪一个元素（以及不删除），对剩余元素求 gcd 与 lcm 的乘积取最大。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax
    .text
    .globl maxScore
maxScore:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    xorl %r14d, %r14d  # best = 0
    xorl %r15d, %r15d  # remove = 0 .. n（n 表示不删除）
.LmaxScoreouter:
    cmpl %r13d, %r15d
    jg .LmaxScoredone
    xorl %r8d, %r8d  # g = 0
    movl $1, %r9d  # l = 1
    xorl %ecx, %ecx  # j = 0
.LmaxScoreinner:
    cmpl %r13d, %ecx
    jge .LmaxScoreinner_done
    cmpl %r15d, %ecx
    je .LmaxScoreskip
    movslq (%r12,%rcx,4), %r10  # a = nums[j]
    # g = gcd(g, a)
    movq %r8, %rax
    movq %r10, %rdx
.LmaxScoregcd_g:
    testq %rdx, %rdx
    jz .LmaxScoregcd_g_done
    movq %rdx, %r11
    xorl %edx, %edx
    divq %r11
    movq %r11, %rax
    jmp .LmaxScoregcd_g
.LmaxScoregcd_g_done:
    movq %rax, %r8
    # l = l / gcd(l, a) * a
    movq %r9, %rax
    movq %r10, %rdx
.LmaxScoregcd_l:
    testq %rdx, %rdx
    jz .LmaxScoregcd_l_done
    movq %rdx, %r11
    xorl %edx, %edx
    divq %r11
    movq %r11, %rax
    jmp .LmaxScoregcd_l
.LmaxScoregcd_l_done:
    movq %rax, %r11
    movq %r9, %rax
    xorl %edx, %edx
    divq %r11
    imulq %r10, %rax
    movq %rax, %r9
.LmaxScoreskip:
    incl %ecx
    jmp .LmaxScoreinner
.LmaxScoreinner_done:
    movq %r8, %rax
    imulq %r9, %rax
    cmpq %r14, %rax
    cmovgq %rax, %r14
    incl %r15d
    jmp .LmaxScoreouter
.LmaxScoredone:
    movq %r14, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

