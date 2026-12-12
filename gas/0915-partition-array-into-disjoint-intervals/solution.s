# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 915. Partition Array into Disjoint Intervals
    # int partitionDisjoint(int* nums, int numsSize)
    #
    # 维护左边最大值 maxL 与后缀最小值 sufMin，找第一个 maxL <= sufMin 的分界。
    .equ MAXN, 100000
    .bss
    .balign 4
sufmin:
    .zero 100000 * 4
    .text
    .globl partitionDisjoint
partitionDisjoint:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq sufmin(%rip), %rdi
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %ecx
    movl %ecx, (%rdi,%rax,4)
    decl %eax
.LpartitionDisjointsuf:
    testl %eax, %eax
    js .LpartitionDisjointsufd
    movslq %eax, %rax
    movl (%rbx,%rax,4), %edx
    movslq %eax, %r13
    incl %r13d
    movl (%rdi,%r13,4), %r14d
    cmpl %r14d, %edx
    jg .LpartitionDisjointkeep
    movl %edx, %r14d
.LpartitionDisjointkeep:
    movl %r14d, (%rdi,%rax,4)
    decl %eax
    jmp .LpartitionDisjointsuf
.LpartitionDisjointsufd:
    leaq sufmin(%rip), %rdi
    movl (%rbx), %r13d
    movl $1, %ecx
.LpartitionDisjointscan:
    cmpl %r12d, %ecx
    jge .LpartitionDisjointout
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %r14d
    cmpl %r14d, %r13d
    jle .LpartitionDisjointdone
    movl (%rbx,%rax,4), %edx
    cmpl %r13d, %edx
    jle .LpartitionDisjointn
    movl %edx, %r13d
.LpartitionDisjointn:
    incl %ecx
    jmp .LpartitionDisjointscan
.LpartitionDisjointdone:
.LpartitionDisjointdonei:
    movl %ecx, %eax
    jmp .LpartitionDisjointret
.LpartitionDisjointout:
    movl %r12d, %eax
.LpartitionDisjointret:
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

