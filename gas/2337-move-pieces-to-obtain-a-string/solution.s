# LeetCode 2337. Move Pieces to Obtain a String
# bool canChange(char *start, char *target)
# 忽略空格后，两个字符串中的 L/R 序列必须完全一致。
# 对每一对匹配的字符：L 只能向左移动，所以 start 中的下标必须 >= target 中的下标；
# R 只能向右移动，所以 start 中的下标必须 <= target 中的下标。
#
# System V AMD64 ABI: rdi = start, rsi = target, 返回值 al

    .text
    .globl  canChange
    .type   canChange, @function
canChange:
    xorl    %ecx, %ecx              # i, index in start
    xorl    %edx, %edx              # j, index in target
.Lcc_next_piece:
    cmpb    $0, (%rdi,%rcx)
    je      .Lcc_start_end
    cmpb    $95, (%rdi,%rcx)        # '_'
    jne     .Lcc_skip_target
    incl    %ecx
    jmp     .Lcc_next_piece
.Lcc_skip_target:
    cmpb    $0, (%rsi,%rdx)
    je      .Lcc_fail               # target 提前结束
    cmpb    $95, (%rsi,%rdx)
    jne     .Lcc_compare
    incl    %edx
    jmp     .Lcc_skip_target
.Lcc_compare:
    movzbl  (%rdi,%rcx), %eax
    cmpb    (%rsi,%rdx), %al
    jne     .Lcc_fail
    cmpb    $76, %al                # 'L'
    jne     .Lcc_check_r
    cmpl    %edx, %ecx
    jl      .Lcc_fail               # L 不能右移
    jmp     .Lcc_advance
.Lcc_check_r:
    cmpl    %edx, %ecx
    jg      .Lcc_fail               # R 不能左移
.Lcc_advance:
    incl    %ecx
    incl    %edx
    jmp     .Lcc_next_piece
.Lcc_start_end:
    # start 已结束，target 剩下的必须全是空格
    cmpb    $0, (%rsi,%rdx)
    je      .Lcc_ok
    cmpb    $95, (%rsi,%rdx)
    jne     .Lcc_fail
    incl    %edx
    jmp     .Lcc_start_end
.Lcc_ok:
    movl    $1, %eax
    ret
.Lcc_fail:
    xorl    %eax, %eax
    ret
    .size   canChange, .-canChange

    .section .note.GNU-stack,"",@progbits