# LeetCode 1881. Maximum Value after Insertion
# char *maxValue(char *n, int x)
# 正数：插入到第一个比 x 小的数字之前，使高位尽量大。
# 负数：插入到第一个比 x 大的数字之前，使绝对值尽量小。
# 结果写入静态缓冲区。
#
# System V AMD64 ABI: rdi = n, esi = x, 返回值 rax

    .text
    .globl  maxValue
    .type   maxValue, @function
maxValue:
    leaq    mv_buffer(%rip), %r8

    xorl    %ecx, %ecx              # 原字符串长度
.Lmv_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmv_have_len
    incl    %ecx
    jmp     .Lmv_len
.Lmv_have_len:
    xorl    %edx, %edx              # 插入位置
    cmpb    $45, (%rdi)             # '-'
    jne     .Lmv_positive
    movl    $1, %edx
.Lmv_neg_scan:
    cmpl    %ecx, %edx
    jge     .Lmv_copy
    movb    (%rdi,%rdx), %al
    subb    $48, %al
    cmpb    %sil, %al
    jg      .Lmv_copy               # 第一个大于 x 的数字，插在它前面
    incl    %edx
    jmp     .Lmv_neg_scan

.Lmv_positive:
    cmpl    %ecx, %edx
    jge     .Lmv_copy
    movb    (%rdi,%rdx), %al
    subb    $48, %al
    cmpb    %sil, %al
    jl      .Lmv_copy               # 第一个小于 x 的数字，插在它前面
    incl    %edx
    jmp     .Lmv_positive

.Lmv_copy:
    movq    %r8, %r9                # 输出指针
    xorl    %r10d, %r10d            # 输出下标
    xorl    %r11d, %r11d            # 输入下标
.Lmv_copy_loop:
    cmpl    %ecx, %r11d
    jge     .Lmv_after
    cmpl    %edx, %r11d
    jne     .Lmv_copy_one
    movb    %sil, %al
    addb    $48, %al
    movb    %al, (%r9,%r10)
    incl    %r10d
.Lmv_copy_one:
    movb    (%rdi,%r11), %al
    movb    %al, (%r9,%r10)
    incl    %r10d
    incl    %r11d
    jmp     .Lmv_copy_loop
.Lmv_after:
    cmpl    %edx, %r11d
    jne     .Lmv_terminate
    movb    %sil, %al
    addb    $48, %al
    movb    %al, (%r9,%r10)
    incl    %r10d
.Lmv_terminate:
    movb    $0, (%r9,%r10)
    movq    %r9, %rax
    ret
    .size   maxValue, .-maxValue

    .bss
mv_buffer:
    .zero   100005

    .section .note.GNU-stack,"",@progbits