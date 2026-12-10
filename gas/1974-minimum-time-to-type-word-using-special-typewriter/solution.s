# LeetCode 1974. Minimum Time to Type Word Using Special Typewriter
# int minTimeToType(char *word)
# 指针从 a 出发，每输入一个字母花费 1 秒，另加指针移动的环形最短距离。
#
# System V AMD64 ABI: rdi = word, 返回值 eax

    .text
    .globl  minTimeToType
    .type   minTimeToType, @function
minTimeToType:
    xorl    %r8d, %r8d              # 总时间
    movl    $97, %ecx               # 当前指针字符 'a'

.Lmt_loop:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lmt_done

    movl    %eax, %edx
    subl    %ecx, %edx              # 有符号差值
    movl    %edx, %r9d
    sarl    $31, %r9d
    xorl    %r9d, %edx
    subl    %r9d, %edx              # edx = |diff|
    cmpl    $13, %edx
    jle     .Lmt_move
    movl    $26, %r9d
    subl    %edx, %r9d              # 反向绕行更短
    movl    %r9d, %edx

.Lmt_move:
    addl    %edx, %r8d              # 移动时间
    incl    %r8d                    # 输入时间
    movl    %eax, %ecx              # 更新指针
    incq    %rdi
    jmp     .Lmt_loop

.Lmt_done:
    movl    %r8d, %eax
    ret
    .size   minTimeToType, .-minTimeToType

    .section .note.GNU-stack,"",@progbits