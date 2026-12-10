# LeetCode 2165. Smallest Value of the Rearranged Number
# long long smallestNumber(long long num)
# 统计 0..9 每个数字出现的次数。
# 正数：升序排列，最小的非零数字放首位，然后放所有 0，再放其余数字；
# 负数：数字降序排列后取负，绝对值越大数值越小。
#
# System V AMD64 ABI: rdi = num, 返回值 rax

    .text
    .globl  smallestNumber
    .type   smallestNumber, @function
smallestNumber:
    movq    %rdi, %rax
    testq   %rax, %rax
    jnz     .Lsn_nonzero
    xorl    %eax, %eax
    ret

.Lsn_nonzero:
    xorl    %r8d, %r8d              # 符号位，0 表示非负
    testq   %rax, %rax
    jns     .Lsn_abs_ready
    movl    $1, %r8d
    negq    %rax
.Lsn_abs_ready:
    leaq    digit_count(%rip), %r9
    xorl    %ecx, %ecx
.Lsn_clear:
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    cmpl    $10, %ecx
    jl      .Lsn_clear

    movq    $10, %r10
.Lsn_extract:
    testq   %rax, %rax
    jz      .Lsn_build
    xorl    %edx, %edx
    divq    %r10                    # rax /= 10，rdx = 当前最低位
    incl    (%r9,%rdx,4)
    jmp     .Lsn_extract

.Lsn_build:
    xorl    %eax, %eax              # 结果
    testl   %r8d, %r8d
    jnz     .Lsn_negative

    # 正数：找到最小的非零数字作为首位
    movl    $1, %ecx
.Lsn_find_first:
    cmpl    $9, %ecx
    jg      .Lsn_positive_rest
    cmpl    $0, (%r9,%rcx,4)
    jg      .Lsn_take_first
    incl    %ecx
    jmp     .Lsn_find_first
.Lsn_take_first:
    movl    %ecx, %eax
    decl    (%r9,%rcx,4)

.Lsn_positive_rest:
    xorl    %ecx, %ecx
.Lsn_rest_loop:
    cmpl    $10, %ecx
    jge     .Lsn_done
    cmpl    $0, (%r9,%rcx,4)
    jle     .Lsn_next_digit
    imulq   $10, %rax, %rax
    addq    %rcx, %rax
    decl    (%r9,%rcx,4)
    jmp     .Lsn_rest_loop
.Lsn_next_digit:
    incl    %ecx
    jmp     .Lsn_rest_loop

.Lsn_negative:
    movl    $9, %ecx
.Lsn_neg_loop:
    cmpl    $0, %ecx
    jl      .Lsn_neg_done
    cmpl    $0, (%r9,%rcx,4)
    jle     .Lsn_neg_next
    imulq   $10, %rax, %rax
    addq    %rcx, %rax
    decl    (%r9,%rcx,4)
    jmp     .Lsn_neg_loop
.Lsn_neg_next:
    decl    %ecx
    jmp     .Lsn_neg_loop
.Lsn_neg_done:
    negq    %rax
.Lsn_done:
    ret
    .size   smallestNumber, .-smallestNumber

    .bss
    .align  4
digit_count:
    .zero   40

    .section .note.GNU-stack,"",@progbits