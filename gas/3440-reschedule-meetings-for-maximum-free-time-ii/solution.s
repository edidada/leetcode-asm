# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3440. Reschedule Meetings for Maximum Free Time II
    # int maxFreeTime(int eventTime, int *startTime, int startTimeSize,
    #                 int *endTime, int endTimeSize)
    # At most one meeting is moved.  If meeting i is moved, gaps i and i+1 merge
    # with its duration; this is only possible when the duration fits into some
    # other gap.  Prefix/suffix maxima answer that check in O(1).
    #
    # System V AMD64 ABI: edi = eventTime, rsi = startTime, edx = startTimeSize,
    #                      rcx = endTime, r8d = endTimeSize
    .bss
    .balign 4
rf_gaps:
    .zero 100005 * 4
rf_pre:
    .zero 100005 * 4
rf_suf:
    .zero 100005 * 4
    .text
    .globl maxFreeTime
maxFreeTime:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # eventTime
    movq %rsi, %r13  # startTime
    movq %rcx, %r14  # endTime
    movl %edx, %ebx  # n
    testl %ebx, %ebx
    jnz .LmaxFreeTimewith_meetings
    movl %r12d, %eax
    jmp .LmaxFreeTimeout
.LmaxFreeTimewith_meetings:
    leaq rf_gaps(%rip), %r15
    movl (%r13), %eax
    movl %eax, (%r15)  # gap[0]
    movl $1, %ecx
.LmaxFreeTimegap_loop:
    cmpl %ebx, %ecx
    jge .LmaxFreeTimelast_gap
    movl (%r13,%rcx,4), %eax
    movl -4(%r14,%rcx,4), %edx
    subl %edx, %eax
    movl %eax, (%r15,%rcx,4)
    incl %ecx
    jmp .LmaxFreeTimegap_loop
.LmaxFreeTimelast_gap:
    movl %r12d, %eax
    movl -4(%r14,%rbx,4), %edx
    subl %edx, %eax
    movl %eax, (%r15,%rbx,4)
    # prefix maximum of gaps
    leaq rf_pre(%rip), %r8
    movl (%r15), %eax
    movl %eax, (%r8)
    movl $1, %ecx
.LmaxFreeTimepre_loop:
    cmpl %ebx, %ecx
    jg .LmaxFreeTimepre_done
    movl -4(%r8,%rcx,4), %eax
    cmpl %eax, (%r15,%rcx,4)
    cmovgl (%r15,%rcx,4), %eax
    movl %eax, (%r8,%rcx,4)
    incl %ecx
    jmp .LmaxFreeTimepre_loop
.LmaxFreeTimepre_done:
    # suffix maximum of gaps
    leaq rf_suf(%rip), %r9
    movl (%r15,%rbx,4), %eax
    movl %eax, (%r9,%rbx,4)
    movl %ebx, %ecx
    decl %ecx
.LmaxFreeTimesuf_loop:
    cmpl $0, %ecx
    jl .LmaxFreeTimesuf_done
    movl 4(%r9,%rcx,4), %eax
    cmpl %eax, (%r15,%rcx,4)
    cmovgl (%r15,%rcx,4), %eax
    movl %eax, (%r9,%rcx,4)
    decl %ecx
    jmp .LmaxFreeTimesuf_loop
.LmaxFreeTimesuf_done:
    # baseline: the largest untouched gap
    movl (%r8,%rbx,4), %ebp  # candidate answer
    xorl %ecx, %ecx  # meeting index
.LmaxFreeTimemeeting_loop:
    cmpl %ebx, %ecx
    jge .LmaxFreeTimemeetings_done
    movl (%r14,%rcx,4), %eax
    subl (%r13,%rcx,4), %eax  # duration
    movl %eax, %r10d
    # moving the meeting to an edge of its own two gaps merges them
    movl (%r15,%rcx,4), %eax
    addl 4(%r15,%rcx,4), %eax
    cmpl %ebp, %eax
    cmovgl %eax, %ebp
    # largest gap strictly before gap[i]
    xorl %r11d, %r11d
    cmpl $1, %ecx
    jl .LmaxFreeTimeno_left
    movl -4(%r8,%rcx,4), %r11d
.LmaxFreeTimeno_left:
    # largest gap strictly after gap[i+1]
    leal 2(%rcx), %edx
    cmpl %ebx, %edx
    jg .LmaxFreeTimeno_right
    movl (%r9,%rdx,4), %eax
    cmpl %r11d, %eax
    cmovgl %eax, %r11d
.LmaxFreeTimeno_right:
    cmpl %r10d, %r11d
    jl .LmaxFreeTimenext_meeting
    # the whole affected range becomes free
    movl (%r15,%rcx,4), %eax
    addl %r10d, %eax
    addl 4(%r15,%rcx,4), %eax
    cmpl %ebp, %eax
    cmovgl %eax, %ebp
.LmaxFreeTimenext_meeting:
    incl %ecx
    jmp .LmaxFreeTimemeeting_loop
.LmaxFreeTimemeetings_done:
    movl %ebp, %eax
.LmaxFreeTimeout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

