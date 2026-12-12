# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3986. Number of Elapsed Seconds Between Two Times
    # int secondsBetweenTimes(char *startTime, char *endTime)
    # 固定格式 "HH:MM:SS"，直接按下标取两位数字换算成秒，差值为负则加一天。
    #
    # System V AMD64 ABI: rdi = startTime, rsi = endTime
    .text
    # to_sec(rdi) -> eax
to_sec:
    movzbl (%rdi), %eax
    subl $48, %eax
    imull $10, %eax, %eax
    movzbl 1(%rdi), %ecx
    subl $48, %ecx
    addl %ecx, %eax
    imull $3600, %eax, %eax
    movzbl 3(%rdi), %ecx
    subl $48, %ecx
    imull $10, %ecx, %ecx
    movzbl 4(%rdi), %edx
    subl $48, %edx
    addl %edx, %ecx
    imull $60, %ecx, %ecx
    addl %ecx, %eax
    movzbl 6(%rdi), %ecx
    subl $48, %ecx
    imull $10, %ecx, %ecx
    movzbl 7(%rdi), %edx
    subl $48, %edx
    addl %edx, %ecx
    addl %ecx, %eax
    ret
    .globl secondsBetweenTimes
secondsBetweenTimes:
    pushq %rbx
    pushq %r12
    movq %rsi, %r12
    call to_sec
    movl %eax, %ebx
    movq %r12, %rdi
    call to_sec
    subl %ebx, %eax
    jns .LsecondsBetweenTimesdone
    addl $86400, %eax
.LsecondsBetweenTimesdone:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

