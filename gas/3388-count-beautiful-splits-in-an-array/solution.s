# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3388. Count Beautiful Splits in an Array
    # int beautifulSplits(int *nums, int numsSize)
    # 枚举切点 i < j，分别检查：
    #   1) nums[0..i] 是 nums[i+1..j] 的前缀；
    #   2) nums[i+1..j] 是 nums[j+1..] 的前缀。
    # 第二种检查用滚动 DP 求 lcp：lcp(s, m) = 1 + lcp(s+1, m+1)（字符相等时）。
    # 行只保留两行（uint16），从右向左逐行计算。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 2
bs_rowa:
    .zero 10005 * 2
bs_rowb:
    .zero 10005 * 2
    .text
    .globl beautifulSplits
beautifulSplits:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    xorl %eax, %eax
    cmpl $3, %r12d
    jl .LbeautifulSplitsout
    # 清空两行缓冲区（含下标 n 的哨兵 0）
    leaq bs_rowa(%rip), %r14
    leaq bs_rowb(%rip), %r15
    xorl %ecx, %ecx
.LbeautifulSplitsclear:
    cmpl %r12d, %ecx
    jg .LbeautifulSplitsclear_done
    movw $0, (%r14,%rcx,2)
    movw $0, (%r15,%rcx,2)
    incl %ecx
    jmp .LbeautifulSplitsclear
.LbeautifulSplitsclear_done:
    xorl %r13d, %r13d  # 答案计数
    movl %r12d, %ebx
    subl $3, %ebx  # i = n - 3
.LbeautifulSplitsi_loop:
    testl %ebx, %ebx
    js .LbeautifulSplitsdone
    leal 1(%rbx), %r8d  # s = i + 1
    # 计算 row_s[m]（m > s），读 row_{s+1}，写到 r14
    movl %r12d, %ecx
    decl %ecx  # m = n - 1
.LbeautifulSplitsrow_loop:
    leal 1(%r8), %eax
    cmpl %eax, %ecx
    jl .LbeautifulSplitsrow_done
    movl (%rdi,%r8,4), %edx
    cmpl (%rdi,%rcx,4), %edx
    jne .LbeautifulSplitsrow_zero
    leal 1(%rcx), %eax
    movzwl (%r15,%rax,2), %edx
    incl %edx
    movw %dx, (%r14,%rcx,2)
    jmp .LbeautifulSplitsrow_next
.LbeautifulSplitsrow_zero:
    movw $0, (%r14,%rcx,2)
.LbeautifulSplitsrow_next:
    decl %ecx
    jmp .LbeautifulSplitsrow_loop
.LbeautifulSplitsrow_done:
    # 条件 1：nums[0..i] == nums[s..s+i]，需要 2i+2 <= n
    movl $0, %r10d  # flag
    leal 2(%rbx,%rbx,1), %eax
    cmpl %r12d, %eax
    jg .LbeautifulSplitsc1_done
    movl $1, %r10d
    xorl %r9d, %r9d
.LbeautifulSplitsc1_loop:
    cmpl %ebx, %r9d
    jg .LbeautifulSplitsc1_done
    movl (%rdi,%r9,4), %eax
    leal (%r8,%r9,1), %edx
    cmpl (%rdi,%rdx,4), %eax
    jne .LbeautifulSplitsc1_fail
    incl %r9d
    jmp .LbeautifulSplitsc1_loop
.LbeautifulSplitsc1_fail:
    xorl %r10d, %r10d
.LbeautifulSplitsc1_done:
    # 枚举 j
    leal 1(%rbx), %ebp
.LbeautifulSplitsj_loop:
    movl %r12d, %eax
    subl $2, %eax
    cmpl %eax, %ebp
    jg .LbeautifulSplitsi_next
    testl %r10d, %r10d
    jz .LbeautifulSplitschk2
    leal 1(%rbx,%rbx,1), %eax
    cmpl %eax, %ebp
    jge .LbeautifulSplitshit
.LbeautifulSplitschk2:
    movl %ebp, %eax
    subl %ebx, %eax  # len2 = j - i
    movl %r12d, %ecx
    decl %ecx
    subl %ebp, %ecx  # len3 = n - 1 - j
    cmpl %ecx, %eax
    jg .LbeautifulSplitsj_next
    leal 1(%rbp), %edx
    movzwl (%r14,%rdx,2), %edx
    cmpl %eax, %edx
    jl .LbeautifulSplitsj_next
.LbeautifulSplitshit:
    incl %r13d
.LbeautifulSplitsj_next:
    incl %ebp
    jmp .LbeautifulSplitsj_loop
.LbeautifulSplitsi_next:
    xchgq %r15, %r14
    decl %ebx
    jmp .LbeautifulSplitsi_loop
.LbeautifulSplitsdone:
    movl %r13d, %eax
.LbeautifulSplitsout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

