# LeetCode 1228. Missing Number In Arithmetic Progression
# int missingNumber(int *arr, int arrSize)
# 缺失值一定在数列内部，因此最小值和最大值就是完整等差数列的首末项。
# 用完整数列的和减去实际数组的和即可，输入顺序不影响结果。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  missingNumber
    .type   missingNumber, @function
missingNumber:
    xorl    %r8d, %r8d              # 实际元素和
    movl    (%rdi), %r9d            # 最小值
    movl    %r9d, %r10d             # 最大值
    xorl    %ecx, %ecx

.Lmn_loop:
    cmpl    %esi, %ecx
    jge     .Lmn_after
    movl    (%rdi,%rcx,4), %eax
    movslq  %eax, %rdx
    addq    %rdx, %r8
    cmpl    %r9d, %eax
    jge     .Lmn_check_max
    movl    %eax, %r9d
.Lmn_check_max:
    cmpl    %r10d, %eax
    jle     .Lmn_next
    movl    %eax, %r10d
.Lmn_next:
    incl    %ecx
    jmp     .Lmn_loop

.Lmn_after:
    leal    1(%rsi), %edx           # 完整数列长度
    movslq  %edx, %rdx
    movl    %r9d, %eax
    addl    %r10d, %eax             # 首项 + 末项
    movslq  %eax, %rax
    imulq   %rdx, %rax              # 长度 * (首项 + 末项)
    sarq    $1, %rax                # 完整数列和
    subq    %r8, %rax               # 缺失值
    ret
    .size   missingNumber, .-missingNumber

    .section .note.GNU-stack,"",@progbits