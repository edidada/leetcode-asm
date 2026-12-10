# LeetCode 1784. Check if Binary String Has at Most One Segment of Ones
# bool checkOnesSegment(char *s)
# 统计连续 1 的段数（从 0 跳到 1 的次数），判断是否不超过 1。
#
# System V AMD64 ABI: rdi = s, 返回值 eax = 0/1

    .text
    .globl  checkOnesSegment
    .type   checkOnesSegment, @function
checkOnesSegment:
    xorl    %eax, %eax              # 段数
    xorl    %edx, %edx              # 当前是否处于 1 的段中

.Lco_loop:
    movb    (%rdi), %cl
    testb   %cl, %cl
    jz      .Lco_done
    cmpb    $49, %cl                # '1'
    jne     .Lco_zero

    testl   %edx, %edx
    jnz     .Lco_next
    incl    %eax                    # 从 0 进入新的 1 段
    movl    $1, %edx
    jmp     .Lco_next

.Lco_zero:
    xorl    %edx, %edx

.Lco_next:
    incq    %rdi
    jmp     .Lco_loop

.Lco_done:
    cmpl    $1, %eax
    setle   %al
    movzbl  %al, %eax
    ret
    .size   checkOnesSegment, .-checkOnesSegment

    .section .note.GNU-stack,"",@progbits