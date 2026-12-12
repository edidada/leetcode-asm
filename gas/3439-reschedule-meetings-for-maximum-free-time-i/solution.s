# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3439. Reschedule Meetings for Maximum Free Time I
    # int maxFreeTime(int eventTime, int k, int *startTime, int startTimeSize,
    #                 int *endTime, int endTimeSize)
    # Moving k meetings can merge k+1 consecutive free gaps.  Build the n+1
    # gaps and take the maximum sum of a window of k+1 gaps.
    #
    # System V AMD64 ABI: edi = eventTime, esi = k, rdx = startTime,
    #                      ecx = startTimeSize, r8 = endTime, r9d = endTimeSize
    .bss
    .balign 4
rm_gaps:
    .zero 100005 * 4
    .text
    .globl maxFreeTime
maxFreeTime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # eventTime
    movl %esi, %r13d  # k
    movq %rdx, %r14  # startTime
    movq %r8, %r15  # endTime
    movl %ecx, %ebx  # n
    leaq rm_gaps(%rip), %r10
    testl %ebx, %ebx
    jnz .LmaxFreeTimewith_meetings
    movl %r12d, (%r10)
    jmp .LmaxFreeTimefilled
.LmaxFreeTimewith_meetings:
    movl (%r14), %eax
    movl %eax, (%r10)  # gap[0]
    movl $1, %ecx
.LmaxFreeTimegap_loop:
    cmpl %ebx, %ecx
    jge .LmaxFreeTimelast_gap
    movl (%r14,%rcx,4), %eax
    movl -4(%r15,%rcx,4), %edx
    subl %edx, %eax
    movl %eax, (%r10,%rcx,4)
    incl %ecx
    jmp .LmaxFreeTimegap_loop
.LmaxFreeTimelast_gap:
    movl %r12d, %eax
    movl -4(%r15,%rbx,4), %edx
    subl %edx, %eax
    movl %eax, (%r10,%rbx,4)
.LmaxFreeTimefilled:
    # number of gaps = n + 1
    leal 1(%rbx), %r11d
    cmpl %r11d, %r13d
    jl .LmaxFreeTimesliding
    movl %r12d, %eax  # all meetings can be moved
    jmp .LmaxFreeTimeout
.LmaxFreeTimesliding:
    xorl %eax, %eax  # answer
    xorl %r8d, %r8d  # window sum
    xorl %ecx, %ecx  # i
.LmaxFreeTimeslide_loop:
    cmpl %r11d, %ecx
    jge .LmaxFreeTimeslide_done
    addl (%r10,%rcx,4), %r8d
    cmpl %r13d, %ecx
    jl .LmaxFreeTimeslide_next
    cmpl %eax, %r8d
    cmovgl %r8d, %eax
    movl %ecx, %edx
    subl %r13d, %edx
    subl (%r10,%rdx,4), %r8d
.LmaxFreeTimeslide_next:
    incl %ecx
    jmp .LmaxFreeTimeslide_loop
.LmaxFreeTimeslide_done:
.LmaxFreeTimeout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

