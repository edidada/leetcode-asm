# LeetCode 58. Length of Last Word
# int lengthOfLastWord(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 eax
# 先到串尾，跳过尾部空格，再向前数单词长度

    .text
    .globl  lengthOfLastWord
    .type   lengthOfLastWord, @function
lengthOfLastWord:
    xorl    %ecx, %ecx
.Llw_end:
    cmpb    $0, (%rdi,%rcx)
    je      .Llw_skip_trailing
    incl    %ecx
    jmp     .Llw_end
.Llw_skip_trailing:
    decl    %ecx                    # 指向最后一个字符
.Llw_spaces:
    testl   %ecx, %ecx
    js      .Llw_zero
    cmpb    $32, (%rdi,%rcx)        # ' '
    jne     .Llw_count
    decl    %ecx
    jmp     .Llw_spaces
.Llw_count:
    xorl    %eax, %eax
.Llw_count_loop:
    testl   %ecx, %ecx
    js      .Llw_done
    cmpb    $32, (%rdi,%rcx)
    je      .Llw_done
    incl    %eax
    decl    %ecx
    jmp     .Llw_count_loop
.Llw_done:
    ret
.Llw_zero:
    xorl    %eax, %eax
    ret
    .size   lengthOfLastWord, .-lengthOfLastWord

    .section .note.GNU-stack,"",@progbits