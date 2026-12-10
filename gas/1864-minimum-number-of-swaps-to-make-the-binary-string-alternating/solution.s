# LeetCode 1864. Minimum Number of Swaps to Make the Binary String Alternating
# int minSwaps(char *s)
# 统计 0 与 1 的数量。若数量差超过 1 则不可能。分别计算两种交替模式下的
# 错位数，交换次数为错位数的一半；数量相等时取较小值，否则只能采用
# 数量较多字符开头的模式。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minSwaps
    .type   minSwaps, @function
minSwaps:
    xorl    %r8d, %r8d              # 长度
    xorl    %r9d, %r9d              # 0 的个数
    xorl    %r10d, %r10d            # 以 0 开头的模式下的错位数

.Lms_loop:
    movb    (%rdi,%r8), %al
    testb   %al, %al
    jz      .Lms_done
    cmpb    $48, %al                # '0'
    jne     .Lms_not_zero
    incl    %r9d
.Lms_not_zero:
    testl   $1, %r8d
    jnz     .Lms_odd
    cmpb    $48, %al                # 偶数位期望 0
    je      .Lms_next
    incl    %r10d
    jmp     .Lms_next
.Lms_odd:
    cmpb    $49, %al                # 奇数位期望 1
    je      .Lms_next
    incl    %r10d
.Lms_next:
    incl    %r8d
    jmp     .Lms_loop

.Lms_done:
    movl    %r8d, %eax
    subl    %r9d, %eax              # 1 的个数
    movl    %r9d, %ecx
    subl    %eax, %ecx              # zeros - ones
    cmpl    $1, %ecx
    jg      .Lms_impossible
    cmpl    $-1, %ecx
    jl      .Lms_impossible

    movl    %r8d, %edx
    subl    %r10d, %edx             # 以 1 开头的模式下的错位数
    testl   %ecx, %ecx
    jz      .Lms_equal
    jg      .Lms_start_zero
    movl    %edx, %eax              # 1 更多，必须 1 开头
    shrl    $1, %eax
    ret
.Lms_start_zero:
    movl    %r10d, %eax
    shrl    $1, %eax
    ret
.Lms_equal:
    cmpl    %edx, %r10d
    jle     .Lms_use_zero
    movl    %edx, %eax
    shrl    $1, %eax
    ret
.Lms_use_zero:
    movl    %r10d, %eax
    shrl    $1, %eax
    ret

.Lms_impossible:
    movl    $-1, %eax
    ret
    .size   minSwaps, .-minSwaps

    .section .note.GNU-stack,"",@progbits