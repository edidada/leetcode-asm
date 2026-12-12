# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1589. Maximum Sum Obtained of Any Permutation
    # int maxSumRangeQuery(int* nums, int numsSize, int** requests, int requestsSize, int* requestsColSize)
    #
    # 差分数组求每个位置被覆盖次数，次数与数值都降序配对，乘积求和取模。
    .bss
diff89:
    .zero 100005 * 4
    .text
cmp89a:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp89alt
    jg .Lcmp89agt
    xorl %eax, %eax
    ret
.Lcmp89alt:
    movl $-1, %eax
    ret
.Lcmp89agt:
    movl $1, %eax
    ret
cmp89d:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jg .Lcmp89dgt
    jl .Lcmp89dlt
    xorl %eax, %eax
    ret
.Lcmp89dgt:
    movl $-1, %eax
    ret
.Lcmp89dlt:
    movl $1, %eax
    ret
    .globl maxSumRangeQuery
maxSumRangeQuery:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rsp, %rbp
    movq %rdi, %rbx  # nums
    movl %esi, %r12d  # n
    movq %rdx, %r13  # requests
    movl %ecx, %r14d  # requestsSize
    leaq diff89(%rip), %r15
    xorl %ecx, %ecx
    movl %r12d, %eax
    incl %eax
.LmaxSumRangeQueryz:
    cmpl %eax, %ecx
    jge .LmaxSumRangeQueryzd
    movslq %ecx, %rdx
    movl $0, (%r15,%rdx,4)
    incl %ecx
    jmp .LmaxSumRangeQueryz
.LmaxSumRangeQueryzd:
    xorl %ecx, %ecx
.LmaxSumRangeQueryrl:
    cmpl %r14d, %ecx
    jge .LmaxSumRangeQueryrld
    movslq %ecx, %rax
    movq (%r13,%rax,8), %rdx
    movl (%rdx), %r8d
    movl 4(%rdx), %r9d
    movslq %r8d, %r8
    incl (%r15,%r8,4)
    movl %r9d, %eax
    incl %eax
    movslq %eax, %rax
    decl (%r15,%rax,4)
    incl %ecx
    jmp .LmaxSumRangeQueryrl
.LmaxSumRangeQueryrld:
    # 前缀和变成覆盖次数
    movl $0, %r8d
    xorl %ecx, %ecx
.LmaxSumRangeQuerypf:
    cmpl %r12d, %ecx
    jge .LmaxSumRangeQuerypfd
    movslq %ecx, %rax
    movl (%r15,%rax,4), %eax
    addl %eax, %r8d
    movslq %ecx, %rdx
    movl %r8d, (%r15,%rdx,4)
    incl %ecx
    jmp .LmaxSumRangeQuerypf
.LmaxSumRangeQuerypfd:
    # 排序：次数降序，nums 降序
    movq %r15, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp89d(%rip), %rcx
    call qsort@PLT
    movq %rbx, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp89d(%rip), %rcx
    call qsort@PLT
    xorl %r8d, %r8d  # 和（64 位）
    xorl %r10d, %r10d  # 下标
    movl $1000000007, %r11d
.LmaxSumRangeQuerysm:
    cmpl %r12d, %r10d
    jge .LmaxSumRangeQuerysmd
    movslq %r10d, %rax
    movl (%rbx,%rax,4), %eax
    movslq %eax, %rax
    movslq %r10d, %rdx
    movl (%r15,%rdx,4), %edx
    movslq %edx, %rdx
    imulq %rdx, %rax
    addq %rax, %r8
    movq %r8, %rax
    xorl %edx, %edx
    divq %r11
    movq %rdx, %r8
    incl %r10d
    jmp .LmaxSumRangeQuerysm
.LmaxSumRangeQuerysmd:
    movl %r8d, %eax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

