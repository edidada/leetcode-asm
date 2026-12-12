# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3386. Button with Longest Push Time
    # int buttonWithLongestTime(int **events, int eventsSize, int *eventsColSize)
    # events[i] = [按钮编号, 按下时刻]。持续时间为相邻时刻之差
    # （第一个事件从 0 算起），取最长的；长度相同取编号最小。
    #
    # System V AMD64 ABI: rdi = events, esi = eventsSize, rdx = eventsColSize
    .text
    .globl buttonWithLongestTime
buttonWithLongestTime:
    movq (%rdi), %r8  # events[0]
    movl (%r8), %r9d  # best_button = events[0][0]
    movl 4(%r8), %r10d  # best_time = events[0][1]
    movl 4(%r8), %edx  # prev_time
    movl $1, %r11d  # i = 1
.LbuttonWithLongestTimeloop:
    cmpl %esi, %r11d
    jge .LbuttonWithLongestTimedone
    movq (%rdi,%r11,8), %rcx
    movl (%rcx), %r8d  # button
    movl 4(%rcx), %eax  # time
    movl %eax, %ecx
    subl %edx, %ecx  # duration = time - prev_time
    movl %eax, %edx  # prev_time = time
    cmpl %r10d, %ecx
    jl .LbuttonWithLongestTimenext  # 更短，忽略
    jg .LbuttonWithLongestTimebetter  # 更长，直接更新
    cmpl %r9d, %r8d
    jge .LbuttonWithLongestTimenext  # 长度相同且编号不更小
.LbuttonWithLongestTimebetter:
    movl %ecx, %r10d
    movl %r8d, %r9d
.LbuttonWithLongestTimenext:
    incl %r11d
    jmp .LbuttonWithLongestTimeloop
.LbuttonWithLongestTimedone:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

