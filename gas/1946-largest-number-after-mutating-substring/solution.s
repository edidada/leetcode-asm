# LeetCode 1946. Largest Number After Mutating Substring
# char *maximumNumber(char *num, int changeSize, int *change)
# 从左到右找到第一个 change[d] 大于 d 的位置作为替换区间起点，随后只要
# change[d] 不小于 d 就继续替换；一旦 change[d] 小于 d 立即停止。
# 直接原地修改 num 并返回。
#
# System V AMD64 ABI: rdi = num, esi = changeSize, rdx = change, 返回值 rax

    .text
    .globl  maximumNumber
    .type   maximumNumber, @function
maximumNumber:
    movq    %rdi, %rax              # 返回值
    movq    %rdx, %r9               # change 数组

    # 求字符串长度
    xorl    %ecx, %ecx
.Lmn_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmn_len_done
    incl    %ecx
    jmp     .Lmn_len
.Lmn_len_done:
    xorl    %esi, %esi              # i = 0
.Lmn_find:
    cmpl    %ecx, %esi
    jge     .Lmn_done
    movzbl  (%rdi,%rsi), %edx
    subl    $48, %edx               # '0'
    movl    (%r9,%rdx,4), %r8d
    cmpl    %edx, %r8d
    jg      .Lmn_apply
    incl    %esi
    jmp     .Lmn_find

.Lmn_apply:
    cmpl    %ecx, %esi
    jge     .Lmn_done
    movzbl  (%rdi,%rsi), %edx
    subl    $48, %edx
    movl    (%r9,%rdx,4), %r8d
    cmpl    %edx, %r8d
    jl      .Lmn_done               # 再替换会变小，停止
    addl    $48, %r8d
    movb    %r8b, (%rdi,%rsi)
    incl    %esi
    jmp     .Lmn_apply

.Lmn_done:
    ret
    .size   maximumNumber, .-maximumNumber

    .section .note.GNU-stack,"",@progbits