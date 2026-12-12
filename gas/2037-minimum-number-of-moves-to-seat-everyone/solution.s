# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2037. Minimum Number of Moves to Seat Everyone
    # int minMovesToSeat(int* seats, int seatsSize, int* students, int studentsSize)
    #
    # 两列数排序后逐位求差的绝对值之和。
    .text
    .globl minMovesToSeat
minMovesToSeat:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # seats
    movl %esi, %r12d  # seatsSize
    movq %rdx, %r13  # students
    movl %ecx, %r14d  # studentsSize
    movl $1, %ecx
.LminMovesToSeats1:
    cmpl %r12d, %ecx
    jge .LminMovesToSeats1d
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r8d
    movl %ecx, %r9d
    decl %r9d
.LminMovesToSeath1:
    testl %r9d, %r9d
    js .LminMovesToSeath1d
    movslq %r9d, %rdx
    movl (%rbx,%rdx,4), %eax
    cmpl %r8d, %eax
    jle .LminMovesToSeath1d
    movl %r9d, %r10d
    incl %r10d
    movslq %r10d, %r10
    movl %eax, (%rbx,%r10,4)
    decl %r9d
    jmp .LminMovesToSeath1
.LminMovesToSeath1d:
    movl %r9d, %r10d
    incl %r10d
    movslq %r10d, %r10
    movl %r8d, (%rbx,%r10,4)
    incl %ecx
    jmp .LminMovesToSeats1
.LminMovesToSeats1d:
    movl $1, %ecx
.LminMovesToSeats2:
    cmpl %r14d, %ecx
    jge .LminMovesToSeats2d
    movslq %ecx, %rax
    movl (%r13,%rax,4), %r8d
    movl %ecx, %r9d
    decl %r9d
.LminMovesToSeath2:
    testl %r9d, %r9d
    js .LminMovesToSeath2d
    movslq %r9d, %rdx
    movl (%r13,%rdx,4), %eax
    cmpl %r8d, %eax
    jle .LminMovesToSeath2d
    movl %r9d, %r10d
    incl %r10d
    movslq %r10d, %r10
    movl %eax, (%r13,%r10,4)
    decl %r9d
    jmp .LminMovesToSeath2
.LminMovesToSeath2d:
    movl %r9d, %r10d
    incl %r10d
    movslq %r10d, %r10
    movl %r8d, (%r13,%r10,4)
    incl %ecx
    jmp .LminMovesToSeats2
.LminMovesToSeats2d:
    xorl %r15d, %r15d
    xorl %ecx, %ecx
.LminMovesToSeatsum:
    cmpl %r12d, %ecx
    jge .LminMovesToSeatsumd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movslq %ecx, %rdx
    subl (%r13,%rdx,4), %eax
    movl %eax, %edx
    sarl $31, %edx
    xorl %edx, %eax
    subl %edx, %eax
    addl %eax, %r15d
    incl %ecx
    jmp .LminMovesToSeatsum
.LminMovesToSeatsumd:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

