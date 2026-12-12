# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1276. Number of Burgers with No Waste of Ingredients
    # int* numOfBurgers(int tomatoSlices, int cheeseSlices, int* returnSize)
    #
    # jumbo + small = cheese，4*jumbo + 2*small = tomato
    #   => jumbo = (tomato - 2*cheese) / 2，small = cheese - jumbo
    .text
    .globl numOfBurgers
numOfBurgers:
    pushq %rbx
    pushq %r12
    pushq %r13
    subq $16, %rsp
    movl %edi, %ebx  # tomato
    movl %esi, %r12d  # cheese
    movq %rdx, %r13  # returnSize
    movl %r12d, %eax
    addl %eax, %eax
    movl %ebx, %edx
    subl %eax, %edx  # d = tomato - 2*cheese
    js .LnumOfBurgersfail
    testl $1, %edx
    jnz .LnumOfBurgersfail
    sarl $1, %edx  # jumbo
    movl %r12d, %ecx
    subl %edx, %ecx  # small
    js .LnumOfBurgersfail
    movl %edx, (%rsp)
    movl %ecx, 4(%rsp)
    movl $8, %edi
    call malloc@PLT
    movl (%rsp), %edx
    movl 4(%rsp), %ecx
    movl %edx, (%rax)
    movl %ecx, 4(%rax)
    movl $2, (%r13)
    addq $16, %rsp
    popq %r13
    popq %r12
    popq %rbx
    ret
.LnumOfBurgersfail:
    movl $0, (%r13)
    xorl %eax, %eax
    addq $16, %rsp
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

