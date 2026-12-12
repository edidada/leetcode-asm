# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1109. Corporate Flight Bookings
    # int* corpFlightBookings(int** bookings, int bookingsSize, int* bookingsColSize, int n, int* returnSize)
    #
    # 每条预订是 [first, last, seats]，对区间 [first-1, last-1] 做加法：
    # 差分数组上 diff[first-1] += seats、diff[last] -= seats，前缀和即答案。
    .bss
    .balign 4
cf_diff:
    .zero 20004 * 4
    .text
    .globl corpFlightBookings
corpFlightBookings:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %ecx, %r13d
    movq %r8, (%rsp)
    leaq cf_diff(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    incl %ecx
    rep stosl
    leaq cf_diff(%rip), %r14
    xorl %ecx, %ecx
.LcorpFlightBookingsb:
    cmpl %r12d, %ecx
    jge .LcorpFlightBookingsbd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    movl (%rdx), %eax
    movl 4(%rdx), %r10d
    movl 8(%rdx), %r8d
    leal -1(%eax), %r9d
    movslq %r9d, %r9
    addl %r8d, (%r14,%r9,4)
    movslq %r10d, %r9
    subl %r8d, (%r14,%r9,4)
    incl %ecx
    jmp .LcorpFlightBookingsb
.LcorpFlightBookingsbd:
    movslq %r13d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, %r15
    xorl %ecx, %ecx
    xorl %edx, %edx
.LcorpFlightBookingss:
    cmpl %r13d, %ecx
    jge .LcorpFlightBookingssd
    movslq %ecx, %rax
    movl (%r14,%rax,4), %eax
    addl %eax, %edx
    movslq %ecx, %rax
    movl %edx, (%r15,%rax,4)
    incl %ecx
    jmp .LcorpFlightBookingss
.LcorpFlightBookingssd:
    movq (%rsp), %rcx
    movl %r13d, (%rcx)
    movq %r15, %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

