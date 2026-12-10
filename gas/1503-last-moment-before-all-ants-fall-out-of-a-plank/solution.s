# LeetCode 1503. Last Moment Before All Ants Fall Out of a Plank
# int getLastMoment(int n, int *left, int leftSize, int *right, int rightSize)
# 相撞的蚂蚁等价于互相穿过，因此答案就是 max(向左蚂蚁的位置, n - 向右蚂蚁的位置)。
#
# System V AMD64 ABI: edi = n, rsi = left, edx = leftSize,
#                     rcx = right, r8d = rightSize

    .text
    .globl  getLastMoment
    .type   getLastMoment, @function
getLastMoment:
    xorl    %eax, %eax              # 结果
    xorl    %r9d, %r9d              # 下标
.Lgl_left_loop:
    cmpl    %edx, %r9d
    jge     .Lgl_right_init
    movl    (%rsi,%r9,4), %r10d
    cmpl    %eax, %r10d
    jle     .Lgl_left_next
    movl    %r10d, %eax
.Lgl_left_next:
    incl    %r9d
    jmp     .Lgl_left_loop

.Lgl_right_init:
    xorl    %r9d, %r9d
.Lgl_right_loop:
    cmpl    %r8d, %r9d
    jge     .Lgl_done
    movl    %edi, %r10d
    subl    (%rcx,%r9,4), %r10d
    cmpl    %eax, %r10d
    jle     .Lgl_right_next
    movl    %r10d, %eax
.Lgl_right_next:
    incl    %r9d
    jmp     .Lgl_right_loop

.Lgl_done:
    ret
    .size   getLastMoment, .-getLastMoment

    .section .note.GNU-stack,"",@progbits