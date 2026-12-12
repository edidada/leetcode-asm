# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3917. Count Indices With Opposite Parity
    # int *countOppositeParity(int *nums, int numsSize, int *returnSize)
    # 后缀计数：先统计全数组奇偶个数，从左往右每处理一个就从自己的奇偶计数里减一，
    # 答案即为另一奇偶的剩余后缀个数。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 8
cp_buf:
    .zero 100005 * 4
    .text
    .globl countOppositeParity
countOppositeParity:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdx, %r12
    leaq cp_buf(%rip), %r13
    xorl %r14d, %r14d  # 偶数个数
    xorl %r15d, %r15d  # 奇数个数
    xorl %ecx, %ecx
.LcountOppositeParitycount:
    cmpl %esi, %ecx
    jge .LcountOppositeParityscan
    movl (%rdi,%rcx,4), %eax
    testl $1, %eax
    jnz .LcountOppositeParityodd
    incl %r14d
    jmp .LcountOppositeParityn1
.LcountOppositeParityodd:
    incl %r15d
.LcountOppositeParityn1:
    incl %ecx
    jmp .LcountOppositeParitycount
.LcountOppositeParityscan:
    xorl %ecx, %ecx
.LcountOppositeParityeach:
    cmpl %esi, %ecx
    jge .LcountOppositeParitydone
    movl (%rdi,%rcx,4), %eax
    testl $1, %eax
    jz .LcountOppositeParityeven
    decl %r15d
    movl %r14d, %edx
    jmp .LcountOppositeParitystore
.LcountOppositeParityeven:
    decl %r14d
    movl %r15d, %edx
.LcountOppositeParitystore:
    movslq %ecx, %rax
    movl %edx, (%r13,%rax,4)
    incl %ecx
    jmp .LcountOppositeParityeach
.LcountOppositeParitydone:
    movl %esi, (%r12)
    movq %r13, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

