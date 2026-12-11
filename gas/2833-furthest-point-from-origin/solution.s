# LeetCode 2833. Furthest Point From Origin
# int furthestDistanceFromOrigin(char *moves)
# 统计 L 与 R 的差值，下划线可以任意选择方向，
# 因此答案 = |L - R| + 下划线数量。
#
# System V AMD64 ABI: rdi = moves, 返回值 eax

    .text
    .globl  furthestDistanceFromOrigin
    .type   furthestDistanceFromOrigin, @function
furthestDistanceFromOrigin:
    xorl    %eax, %eax              # balance = L - R
    xorl    %ecx, %ecx              # underscores
    xorl    %edx, %edx

.Lfd_loop:
    movzbl  (%rdi), %edx
    testb   %dl, %dl
    jz      .Lfd_done
    cmpb    $76, %dl                # 'L'
    je      .Lfd_left
    cmpb    $82, %dl                # 'R'
    je      .Lfd_right
    incl    %ecx                    # '_'
    jmp     .Lfd_next

.Lfd_left:
    incl    %eax
    jmp     .Lfd_next

.Lfd_right:
    decl    %eax

.Lfd_next:
    incq    %rdi
    jmp     .Lfd_loop

.Lfd_done:
    movl    %eax, %edx
    sarl    $31, %edx               # mask = balance >> 31
    xorl    %edx, %eax
    subl    %edx, %eax              # eax = |balance|
    addl    %ecx, %eax
    ret
    .size   furthestDistanceFromOrigin, .-furthestDistanceFromOrigin

    .section .note.GNU-stack,"",@progbits