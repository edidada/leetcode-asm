# LeetCode 66. Plus One
# int *plusOne(int *digits, int digitsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = digits, esi = digitsSize, rdx = returnSize
# 复制到静态缓冲区后从末位进位加一

    .text
    .globl  plusOne
    .type   plusOne, @function
plusOne:
    leaq    plus_one_buffer(%rip), %r8
    xorl    %ecx, %ecx
.Lpo_copy:
    cmpl    %esi, %ecx
    jge     .Lpo_add
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lpo_copy
.Lpo_add:
    movl    %esi, %ecx
    decl    %ecx                    # 末位下标
.Lpo_carry:
    testl   %ecx, %ecx
    js      .Lpo_overflow
    movl    (%r8,%rcx,4), %eax
    cmpl    $9, %eax
    jne     .Lpo_inc
    movl    $0, (%r8,%rcx,4)
    decl    %ecx
    jmp     .Lpo_carry
.Lpo_inc:
    incl    %eax
    movl    %eax, (%r8,%rcx,4)
    movl    %esi, (%rdx)            # 长度不变
    movq    %r8, %rax
    ret
.Lpo_overflow:
    movl    %esi, %ecx
    movl    $0, (%r8,%rcx,4)        # 清掉缓冲区残留旧值
    movl    $1, (%r8)               # 最高位补 1
    leal    1(%rsi), %eax
    movl    %eax, (%rdx)
    movq    %r8, %rax
    ret
    .size   plusOne, .-plusOne

    .bss
    .align  4
plus_one_buffer:
    .zero   404

    .section .note.GNU-stack,"",@progbits