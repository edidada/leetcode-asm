# LeetCode 1450. Number of Students Doing Homework at a Given Time
# int busyStudent(int *startTime, int *endTime, int startTimeSize,
#                 int queryTime)
# 统计满足 startTime[i] <= queryTime <= endTime[i] 的学生人数。
#
# System V AMD64 ABI: rdi = startTime, rsi = endTime,
#                     edx = startTimeSize, ecx = queryTime

    .text
    .globl  busyStudent
    .type   busyStudent, @function
busyStudent:
    xorl    %eax, %eax              # count
    xorl    %r8d, %r8d              # i

.Lbs_loop:
    cmpl    %edx, %r8d
    jge     .Lbs_done
    movl    (%rdi,%r8,4), %r9d
    cmpl    %ecx, %r9d
    jg      .Lbs_next
    movl    (%rsi,%r8,4), %r9d
    cmpl    %ecx, %r9d
    jl      .Lbs_next
    incl    %eax
.Lbs_next:
    incl    %r8d
    jmp     .Lbs_loop

.Lbs_done:
    ret
    .size   busyStudent, .-busyStudent

    .section .note.GNU-stack,"",@progbits