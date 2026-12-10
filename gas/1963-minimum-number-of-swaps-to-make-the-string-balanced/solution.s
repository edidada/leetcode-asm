# LeetCode 1963. Minimum Number of Swaps to Make the String Balanced
# int minSwapsBalanced(char *s)
# 扫描字符串，统计未配对的右括号造成的最大深度 maxDiff，
# 每交换一对括号可以消除两层不平衡，答案为 (maxDiff + 1) / 2。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minSwapsBalanced
    .type   minSwapsBalanced, @function
minSwapsBalanced:
    xorl    %r8d, %r8d              # 已见左括号数
    xorl    %r9d, %r9d              # 已见右括号数
    xorl    %r10d, %r10d            # 最大不平衡深度
    xorl    %ecx, %ecx
.Lsb_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lsb_done
    cmpb    $91, %al                # '['
    je      .Lsb_open
    incl    %r9d                    # ']'
    jmp     .Lsb_check
.Lsb_open:
    incl    %r8d
.Lsb_check:
    movl    %r9d, %eax
    subl    %r8d, %eax
    cmpl    %r10d, %eax
    jle     .Lsb_next
    movl    %eax, %r10d
.Lsb_next:
    incl    %ecx
    jmp     .Lsb_loop

.Lsb_done:
    movl    %r10d, %eax
    incl    %eax
    shrl    $1, %eax
    ret
    .size   minSwapsBalanced, .-minSwapsBalanced

    .section .note.GNU-stack,"",@progbits