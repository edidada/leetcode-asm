# LeetCode 1657. Determine if Two Strings Are Close
# bool closeStrings(char *word1, char *word2)
# 两个字符串 close 当且仅当：长度相同、出现的字符集合相同、频次的多重集合相同。
# 统计 26 个字母的频次，插入排序后比较即可。
#
# System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 al

    .text
    .globl  closeStrings
    .type   closeStrings, @function
closeStrings:
    movq    %rdi, %r10              # word1
    movq    %rsi, %r11              # word2
    subq    $224, %rsp              # 两个 26 项的计数数组

    movq    %rsp, %rdi
    xorl    %eax, %eax
    movl    $52, %ecx
    cld
    rep stosl

    # 统计 word1
    xorl    %r8d, %r8d
.Lcl_c1:
    movzbl  (%r10,%r8), %eax
    testl   %eax, %eax
    je      .Lcl_c1_done
    subl    $97, %eax               # 'a'
    incl    (%rsp,%rax,4)
    incl    %r8d
    jmp     .Lcl_c1
.Lcl_c1_done:
    # 统计 word2
    xorl    %r9d, %r9d
.Lcl_c2:
    movzbl  (%r11,%r9), %eax
    testl   %eax, %eax
    je      .Lcl_c2_done
    subl    $97, %eax
    incl    104(%rsp,%rax,4)
    incl    %r9d
    jmp     .Lcl_c2
.Lcl_c2_done:
    cmpl    %r9d, %r8d
    jne     .Lcl_false

    # 字符集合必须相同
    xorl    %ecx, %ecx
.Lcl_presence:
    cmpl    $26, %ecx
    jge     .Lcl_sort1_start
    movl    (%rsp,%rcx,4), %eax
    movl    104(%rsp,%rcx,4), %edx
    testl   %eax, %eax
    je      .Lcl_a_zero
    testl   %edx, %edx
    je      .Lcl_false
    jmp     .Lcl_presence_next
.Lcl_a_zero:
    testl   %edx, %edx
    jne     .Lcl_false
.Lcl_presence_next:
    incl    %ecx
    jmp     .Lcl_presence

    # 对 word1 的频次数组插入排序
.Lcl_sort1_start:
    movl    $1, %ecx
.Lcl_sort1:
    cmpl    $26, %ecx
    jge     .Lcl_sort2_start
    movl    (%rsp,%rcx,4), %eax
    movq    %rcx, %rsi
    decq    %rsi
.Lcl_s1_inner:
    cmpq    $0, %rsi
    jl      .Lcl_s1_place
    movl    (%rsp,%rsi,4), %edx
    cmpl    %eax, %edx
    jle     .Lcl_s1_place
    movl    %edx, 4(%rsp,%rsi,4)
    decq    %rsi
    jmp     .Lcl_s1_inner
.Lcl_s1_place:
    movl    %eax, 4(%rsp,%rsi,4)
    incl    %ecx
    jmp     .Lcl_sort1

    # 对 word2 的频次数组插入排序
.Lcl_sort2_start:
    movl    $1, %ecx
.Lcl_sort2:
    cmpl    $26, %ecx
    jge     .Lcl_compare_arrays
    movl    104(%rsp,%rcx,4), %eax
    movq    %rcx, %rsi
    decq    %rsi
.Lcl_s2_inner:
    cmpq    $0, %rsi
    jl      .Lcl_s2_place
    movl    104(%rsp,%rsi,4), %edx
    cmpl    %eax, %edx
    jle     .Lcl_s2_place
    movl    %edx, 108(%rsp,%rsi,4)
    decq    %rsi
    jmp     .Lcl_s2_inner
.Lcl_s2_place:
    movl    %eax, 108(%rsp,%rsi,4)
    incl    %ecx
    jmp     .Lcl_sort2

.Lcl_compare_arrays:
    xorl    %ecx, %ecx
.Lcl_compare_loop:
    cmpl    $26, %ecx
    jge     .Lcl_true
    movl    (%rsp,%rcx,4), %eax
    cmpl    104(%rsp,%rcx,4), %eax
    jne     .Lcl_false
    incl    %ecx
    jmp     .Lcl_compare_loop

.Lcl_true:
    movl    $1, %eax
    jmp     .Lcl_epilogue
.Lcl_false:
    xorl    %eax, %eax
.Lcl_epilogue:
    addq    $224, %rsp
    ret
    .size   closeStrings, .-closeStrings

    .section .note.GNU-stack,"",@progbits