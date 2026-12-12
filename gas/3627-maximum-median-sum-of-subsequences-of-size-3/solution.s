# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3627. Maximum Median Sum of Subsequences of Size 3
    # long long maximumMedianSum(int *nums, int numsSize)
    # 排序后每个三元组取一个中位数。最优贪心：
    # 丢掉最小的 n/3 个元素作为每组的最小值，随后从下标 n/3 开始每隔一个取一个，
    # 这些元素就是各组的中位数，把它们相加即为最大中位数之和。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    # 升序排序：rdi = a, esi = n
sift_int:
    leal 1(%r9,%r9,1), %eax
    cmpl %r10d, %eax
    jge .Lsift_intdone
    leal 1(%rax), %edx
    cmpl %r10d, %edx
    jge .Lsift_intcmp
    movl (%rdi,%rax,4), %ecx
    movl (%rdi,%rdx,4), %r11d
    cmpl %r11d, %ecx
    jge .Lsift_intcmp
    movl %edx, %eax
.Lsift_intcmp:
    movl (%rdi,%rax,4), %ecx
    movl (%rdi,%r9,4), %edx
    cmpl %ecx, %edx
    jge .Lsift_intdone
    movl %ecx, (%rdi,%r9,4)
    movl %edx, (%rdi,%rax,4)
    movl %eax, %r9d
    jmp sift_int
.Lsift_intdone:
    ret
sort_ints:
    pushq %rbx
    movl %esi, %r8d
    shrl $1, %r8d
    decl %r8d
.Lsort_intsbuild:
    testl %r8d, %r8d
    js .Lsort_intsprep
    movl %r8d, %r9d
    movl %esi, %r10d
    call sift_int
    decl %r8d
    jmp .Lsort_intsbuild
.Lsort_intsprep:
    movl %esi, %r8d
    decl %r8d
.Lsort_intsextract:
    testl %r8d, %r8d
    jle .Lsort_intsdone
    movl (%rdi), %eax
    movl (%rdi,%r8,4), %ecx
    movl %ecx, (%rdi)
    movl %eax, (%rdi,%r8,4)
    xorl %r9d, %r9d
    movl %r8d, %r10d
    call sift_int
    decl %r8d
    jmp .Lsort_intsextract
.Lsort_intsdone:
    popq %rbx
    ret
    .globl maximumMedianSum
maximumMedianSum:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movl %esi, %r12d  # n
    movq %rdi, %r13  # nums
    movq %r13, %rdi
    movl %r12d, %esi
    call sort_ints
    movl %r12d, %eax
    xorl %edx, %edx
    movl $3, %ecx
    divl %ecx
    movl %eax, %ecx  # i = n/3
    xorq %r14, %r14  # 答案
.LmaximumMedianSumloop:
    cmpl %r12d, %ecx
    jge .LmaximumMedianSumdone
    movslq (%r13,%rcx,4), %rax
    addq %rax, %r14
    addl $2, %ecx
    jmp .LmaximumMedianSumloop
.LmaximumMedianSumdone:
    movq %r14, %rax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

