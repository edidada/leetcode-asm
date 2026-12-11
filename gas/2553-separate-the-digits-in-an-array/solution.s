# LeetCode 2553. Separate the Digits in an Array
# int *separateDigits(int *nums, int numsSize, int *returnSize)
# 对每个数从低位到高位取数字，暂存到栈上再逆序写入静态结果数组。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  separateDigits
    .type   separateDigits, @function
separateDigits:
    pushq   %rbx
    pushq   %r12
    subq    $48, %rsp               # 每个数最多 10 位数字的临时区

    leaq    separate_digits_buffer(%rip), %r8
    movq    %rdx, %r12              # returnSize 指针
    xorl    %ebx, %ebx              # 结果长度
    xorl    %r9d, %r9d              # 数组下标

.Lsd_outer:
    cmpl    %esi, %r9d
    jge     .Lsd_done
    movl    (%rdi,%r9,4), %eax
    xorl    %ecx, %ecx              # 位数
    movl    $10, %r11d
    testl   %eax, %eax
    jnz     .Lsd_extract
    movl    $0, (%rsp)              # 数字 0 单独处理
    movl    $1, %ecx
    jmp     .Lsd_write_start

.Lsd_extract:
    xorl    %edx, %edx
    divl    %r11d
    movl    %edx, (%rsp,%rcx,4)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lsd_extract

.Lsd_write_start:
    decl    %ecx                    # 从最高位开始写
.Lsd_write:
    movl    (%rsp,%rcx,4), %edx
    movl    %edx, (%r8,%rbx,4)
    incl    %ebx
    decl    %ecx
    jns     .Lsd_write

    incl    %r9d
    jmp     .Lsd_outer

.Lsd_done:
    movl    %ebx, (%r12)
    movq    %r8, %rax
    addq    $48, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size   separateDigits, .-separateDigits

    .bss
    .align  4
separate_digits_buffer:
    .zero   80000

    .section .note.GNU-stack,"",@progbits