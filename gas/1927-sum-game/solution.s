# LeetCode 1927. Sum Game
# bool sumGame(char *num)
# 统计左右两半的数字和 sL/sR 与问号数 qL/qR：
#   - 问号总数为奇数时 Alice 走最后一步，必胜；
#   - 否则 Bob 只有在 2*(sL-sR) 等于 9*(qR-qL) 时才能保证和相等。
# 返回 true 表示 Alice 获胜。
#
# System V AMD64 ABI: rdi = num, 返回值 al

    .text
    .globl  sumGame
    .type   sumGame, @function
sumGame:
    # 求字符串长度
    xorl    %ecx, %ecx
.Lsg_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lsg_len_done
    incl    %ecx
    jmp     .Lsg_len
.Lsg_len_done:
    movl    %ecx, %edx              # 总长度
    movl    %ecx, %r8d
    shrl    $1, %r8d                # 半长

    xorl    %r9d, %r9d              # sL
    xorl    %r10d, %r10d            # qL
    xorl    %ecx, %ecx
.Lsg_left:
    cmpl    %r8d, %ecx
    jge     .Lsg_right_init
    movzbl  (%rdi,%rcx), %eax
    cmpb    $63, %al                # '?'
    je      .Lsg_left_q
    subl    $48, %eax
    addl    %eax, %r9d
    jmp     .Lsg_left_next
.Lsg_left_q:
    incl    %r10d
.Lsg_left_next:
    incl    %ecx
    jmp     .Lsg_left

.Lsg_right_init:
    xorl    %r11d, %r11d            # sR
    xorl    %esi, %esi              # qR
.Lsg_right:
    cmpl    %edx, %ecx
    jge     .Lsg_judge
    movzbl  (%rdi,%rcx), %eax
    cmpb    $63, %al
    je      .Lsg_right_q
    subl    $48, %eax
    addl    %eax, %r11d
    jmp     .Lsg_right_next
.Lsg_right_q:
    incl    %esi
.Lsg_right_next:
    incl    %ecx
    jmp     .Lsg_right

.Lsg_judge:
    # 问号总数为奇数，Alice 胜
    movl    %r10d, %eax
    addl    %esi, %eax
    testl   $1, %eax
    jnz     .Lsg_alice

    # 2*(sL - sR) 不等于 9*(qR - qL) 时 Alice 胜
    movl    %r9d, %eax
    subl    %r11d, %eax
    shll    $1, %eax
    movl    %esi, %ecx
    subl    %r10d, %ecx
    imull   $9, %ecx, %ecx
    cmpl    %ecx, %eax
    setne   %al
    movzbl  %al, %eax
    ret

.Lsg_alice:
    movl    $1, %eax
    ret
    .size   sumGame, .-sumGame

    .section .note.GNU-stack,"",@progbits