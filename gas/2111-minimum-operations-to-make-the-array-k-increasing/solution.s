# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2111. Minimum Operations to Make the Array K-Increasing
    # int kIncreasing(int* arr, int arrSize, int k)
    #
    # arr 对 k 递增 <=> 每个模 k 同余子序列自身非递减。
    # 每个子序列保留最长非递减子序列（耐心排序 + upper_bound），其余元素必须修改。
    .bss
tail11:
    .zero 100005 * 4
    .text
    .globl kIncreasing
kIncreasing:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # arr
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    xorl %r15d, %r15d  # 保留总数
    xorl %ebp, %ebp  # r = 0..k-1
.LkIncreasingrloop:
    cmpl %r13d, %ebp
    jge .LkIncreasingdone
    xorl %r14d, %r14d  # len = 0
    movl %ebp, %r8d  # idx
.LkIncreasingidx:
    cmpl %r12d, %r8d
    jge .LkIncreasingidxd
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %r11d  # val
    # upper_bound: 第一个 > val 的位置
    xorl %r9d, %r9d  # lo
    movl %r14d, %r10d  # hi
.LkIncreasingbs:
    cmpl %r10d, %r9d
    jge .LkIncreasingbsd
    movl %r9d, %eax
    addl %r10d, %eax
    shrl $1, %eax  # mid
    movslq %eax, %rcx
    leaq tail11(%rip), %rdx
    cmpl %r11d, (%rdx,%rcx,4)
    jle .LkIncreasinggo_right
    movl %eax, %r10d
    jmp .LkIncreasingbs
.LkIncreasinggo_right:
    leal 1(%eax), %r9d
    jmp .LkIncreasingbs
.LkIncreasingbsd:
    leaq tail11(%rip), %rdx
    movslq %r9d, %rcx
    movl %r11d, (%rdx,%rcx,4)
    cmpl %r14d, %r9d
    jl .LkIncreasingnolen
    incl %r14d
.LkIncreasingnolen:
    addl %r13d, %r8d
    jmp .LkIncreasingidx
.LkIncreasingidxd:
    addl %r14d, %r15d
    incl %ebp
    jmp .LkIncreasingrloop
.LkIncreasingdone:
    movl %r12d, %eax
    subl %r15d, %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

