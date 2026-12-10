# LeetCode 1769. Minimum Number of Operations to Move All Balls to Each Box
# int *minOperations(char *boxes, int *returnSize)
# 两次扫描：从左到右累计左侧球数并加上左侧球到当前位置的距离；
# 再从右到左累计右侧球数并累加右侧贡献。
#
# System V AMD64 ABI: rdi = boxes, rsi = returnSize, 返回值 rax

    .text
    .globl  minOperations
    .type   minOperations, @function
minOperations:
    xorl    %ecx, %ecx              # 字符串长度
.Lmo_strlen:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmo_len_done
    incl    %ecx
    jmp     .Lmo_strlen
.Lmo_len_done:
    movl    %ecx, (%rsi)
    leaq    boxes_ops(%rip), %r8

    # 左侧贡献
    xorl    %r9d, %r9d              # 左侧球数
    xorl    %r10d, %r10d            # 左侧距离和
    xorl    %eax, %eax
.Lmo_left:
    cmpl    %ecx, %eax
    jge     .Lmo_right_init
    addl    %r9d, %r10d
    movl    %r10d, (%r8,%rax,4)
    cmpb    $49, (%rdi,%rax)        # '1'
    jne     .Lmo_left_next
    incl    %r9d
.Lmo_left_next:
    incl    %eax
    jmp     .Lmo_left

    # 右侧贡献
.Lmo_right_init:
    xorl    %r9d, %r9d
    xorl    %r10d, %r10d
    movl    %ecx, %eax
    decl    %eax
.Lmo_right:
    testl   %eax, %eax
    js      .Lmo_done
    addl    %r9d, %r10d
    addl    %r10d, (%r8,%rax,4)
    cmpb    $49, (%rdi,%rax)
    jne     .Lmo_right_next
    incl    %r9d
.Lmo_right_next:
    decl    %eax
    jmp     .Lmo_right

.Lmo_done:
    movq    %r8, %rax
    ret
    .size   minOperations, .-minOperations

    .bss
    .align  4
boxes_ops:
    .zero   8020

    .section .note.GNU-stack,"",@progbits