# LeetCode 2129. Capitalize the Title
# char *capitalizeTitle(char *title)
# 原地处理每个单词：长度不超过 2 时全部小写；否则首字母大写、其余小写。
#
# System V AMD64 ABI: rdi = title, 返回值 rax = title

    .text
    .globl  capitalizeTitle
    .type   capitalizeTitle, @function
capitalizeTitle:
    movq    %rdi, %rax              # 返回原字符串
    xorl    %ecx, %ecx              # 当前下标

.Lct_outer:
    movb    (%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Lct_done
    movl    %ecx, %r8d              # 单词起点

.Lct_find_end:
    movb    (%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Lct_have_end
    cmpb    $32, %dl                # ' '
    je      .Lct_have_end
    incl    %ecx
    jmp     .Lct_find_end

.Lct_have_end:
    movl    %ecx, %r9d
    subl    %r8d, %r9d              # 单词长度
    cmpl    $2, %r9d
    jg      .Lct_capitalize

    # 长度不超过 2：全部转小写
    movl    %r8d, %r10d
.Lct_lower_short:
    cmpl    %ecx, %r10d
    jge     .Lct_after_word
    movb    (%rdi,%r10), %dl
    cmpb    $65, %dl                # 'A'
    jb      .Lct_ls_next
    cmpb    $90, %dl                # 'Z'
    ja      .Lct_ls_next
    addb    $32, %dl
    movb    %dl, (%rdi,%r10)
.Lct_ls_next:
    incl    %r10d
    jmp     .Lct_lower_short

.Lct_capitalize:
    # 首字母转大写
    movb    (%rdi,%r8), %dl
    cmpb    $97, %dl                # 'a'
    jb      .Lct_first_done
    cmpb    $122, %dl               # 'z'
    ja      .Lct_first_done
    subb    $32, %dl
    movb    %dl, (%rdi,%r8)
.Lct_first_done:
    leal    1(%r8), %r10d
.Lct_lower_rest:
    cmpl    %ecx, %r10d
    jge     .Lct_after_word
    movb    (%rdi,%r10), %dl
    cmpb    $65, %dl
    jb      .Lct_lr_next
    cmpb    $90, %dl
    ja      .Lct_lr_next
    addb    $32, %dl
    movb    %dl, (%rdi,%r10)
.Lct_lr_next:
    incl    %r10d
    jmp     .Lct_lower_rest

.Lct_after_word:
    cmpb    $32, (%rdi,%rcx)
    jne     .Lct_done
    incl    %ecx                    # 跳过空格
    jmp     .Lct_outer

.Lct_done:
    ret
    .size   capitalizeTitle, .-capitalizeTitle

    .section .note.GNU-stack,"",@progbits