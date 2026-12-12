# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3296. Minimum Number of Seconds to Make Mountain Height Zero
    # long long minNumberOfSeconds(int mountainHeight, int *workerTimes,
    #                              int workerTimesSize)
    # 二分答案时间 T：工人 w 在 T 秒内最多贡献最大的 x 使
    # w * x * (x+1) / 2 <= T，累加所有工人的贡献，若 >= 高度则可行。
    #
    # System V AMD64 ABI: edi = mountainHeight, rsi = workerTimes,
    #                     edx = workerTimesSize, 返回值 rax
    .text
    # 判断时间 edi 是否可行（r12d = H, r13 = workers, r14d = size）
check_time:
    movq %rdi, %r8
    xorl %r9d, %r9d  # 总贡献
    xorl %r10d, %r10d  # 工人下标
.Lcheck_timeck:
    cmpl %r14d, %r10d
    jge .Lcheck_timeck_false
    movslq (%r13,%r10,4), %rax
    cmpq %r8, %rax
    jg .Lcheck_timeck_next  # 一秒都不够
    xorl %r11d, %r11d  # lo
    movl %r12d, %ecx  # hi = H
.Lcheck_timebs_x:
    cmpl %ecx, %r11d
    jg .Lcheck_timebs_x_done
    leal (%r11,%rcx,1), %edi
    shrl $1, %edi  # mid
    leal 1(%rdi), %esi
    movslq %edi, %rdi
    movslq %esi, %rsi
    movq %rdi, %rdx
    imulq %rsi, %rdx
    imulq %rax, %rdx
    shrq $1, %rdx
    cmpq %r8, %rdx
    jg .Lcheck_timelower
    leal 1(%rdi), %r11d
    jmp .Lcheck_timebs_x
.Lcheck_timelower:
    leal -1(%rdi), %ecx
    jmp .Lcheck_timebs_x
.Lcheck_timebs_x_done:
    addl %ecx, %r9d  # ecx = 最大可行 x
    cmpl %r12d, %r9d
    jge .Lcheck_timeck_true
.Lcheck_timeck_next:
    incl %r10d
    jmp .Lcheck_timeck
.Lcheck_timeck_true:
    movl $1, %eax
    ret
.Lcheck_timeck_false:
    xorl %eax, %eax
    ret
    .globl minNumberOfSeconds
minNumberOfSeconds:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # H
    movq %rsi, %r13  # workers
    movl %edx, %r14d  # size
    # hi = maxWorker * H * (H+1) / 2
    movl %r12d, %eax
    movl %eax, %ecx
    incl %ecx
    imulq %rcx, %rax
    shrq $1, %rax
    movq %rax, %rbp
    xorl %ecx, %ecx
    xorl %edx, %edx
.LminNumberOfSecondsmaxw:
    cmpl %r14d, %ecx
    jge .LminNumberOfSecondsmaxw_done
    movl (%r13,%rcx,4), %eax
    cmpl %edx, %eax
    jle .LminNumberOfSecondsmw_next
    movl %eax, %edx
.LminNumberOfSecondsmw_next:
    incl %ecx
    jmp .LminNumberOfSecondsmaxw
.LminNumberOfSecondsmaxw_done:
    movslq %edx, %rdx
    imulq %rdx, %rbp
    movq %rbp, %r15  # hi
    xorl %ebx, %ebx  # lo
.LminNumberOfSecondsbs:
    cmpq %r15, %rbx
    jge .LminNumberOfSecondsans
    leaq (%rbx,%r15,1), %rbp
    shrq $1, %rbp  # mid
    movq %rbp, %rdi
    call check_time
    testl %eax, %eax
    jz .LminNumberOfSecondsnf
    movq %rbp, %r15
    jmp .LminNumberOfSecondsbs
.LminNumberOfSecondsnf:
    leaq 1(%rbp), %rbx
    jmp .LminNumberOfSecondsbs
.LminNumberOfSecondsans:
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

