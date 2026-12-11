# LeetCode 2432. The Employee That Worked on the Longest Task
# int hardestWorker(int n, int **logs, int logsSize, int *logsColSize)
# 每条日志为 [employeeId, leaveTime]。任务时长 = 本次 leaveTime - 上次 leaveTime。
# 取时长最大者，时长相同取更小的 employeeId。
#
# System V AMD64 ABI: edi = n, rsi = logs, edx = logsSize, rcx = logsColSize

    .text
    .globl  hardestWorker
    .type   hardestWorker, @function
hardestWorker:
    xorl    %r8d, %r8d              # previous leave time
    xorl    %r9d, %r9d              # best duration
    movl    $0x7fffffff, %r10d      # best employee id
    xorl    %ecx, %ecx              # index

.Lhw_loop:
    cmpl    %edx, %ecx
    jge     .Lhw_done
    movq    (%rsi,%rcx,8), %r11
    movl    (%r11), %eax            # employee id
    movl    4(%r11), %edi           # leave time

    movl    %edi, %r11d
    subl    %r8d, %r11d             # duration
    movl    %edi, %r8d              # prev = leave time

    cmpl    %r9d, %r11d
    jg      .Lhw_new_best
    jl      .Lhw_next
    cmpl    %r10d, %eax
    jge     .Lhw_next               # 保持稳定

.Lhw_new_best:
    movl    %r11d, %r9d
    movl    %eax, %r10d
.Lhw_next:
    incl    %ecx
    jmp     .Lhw_loop

.Lhw_done:
    movl    %r10d, %eax
    ret
    .size   hardestWorker, .-hardestWorker

    .section .note.GNU-stack,"",@progbits