# LeetCode 1451. Rearrange Words in a Sentence
# char *arrangeWords(char *text)
# 解析出所有单词，按长度做稳定插入排序，最后拼接为静态缓冲区中的字符串。
# 输出时统一小写，并把首字母大写。
#
# System V AMD64 ABI: rdi = text, 返回值 rax

    .text
    .globl  arrangeWords
    .type   arrangeWords, @function
arrangeWords:
    pushq   %rbx
    leaq    arrange_starts(%rip), %r8
    leaq    arrange_lens(%rip), %r9
    xorl    %ecx, %ecx              # 输入下标
    xorl    %r10d, %r10d            # 单词数量

.Law_parse_skip:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Law_parse_done
    cmpb    $32, %al                # ' '
    je      .Law_skip_one
    movl    %ecx, %r11d             # 单词起始位置
    xorl    %edx, %edx              # 单词长度
.Law_scan_word:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Law_end_word
    cmpb    $32, %al
    je      .Law_end_word
    incl    %ecx
    incl    %edx
    jmp     .Law_scan_word
.Law_end_word:
    movl    %r11d, (%r8,%r10,4)
    movl    %edx, (%r9,%r10,4)
    incl    %r10d
    jmp     .Law_parse_skip
.Law_skip_one:
    incl    %ecx
    jmp     .Law_parse_skip

.Law_parse_done:
    # 按长度稳定插入排序
    movl    $1, %ecx
.Law_sort_outer:
    cmpl    %r10d, %ecx
    jge     .Law_sort_done
    movl    (%r8,%rcx,4), %r11d
    movl    (%r9,%rcx,4), %edx
    movl    %ecx, %esi
.Law_sort_inner:
    testl   %esi, %esi
    jz      .Law_place
    leal    -1(%rsi), %eax
    movl    (%r9,%rax,4), %ebx
    cmpl    %edx, %ebx
    jle     .Law_place
    movl    (%r8,%rax,4), %ebx
    movl    %ebx, (%r8,%rsi,4)
    movl    (%r9,%rax,4), %ebx
    movl    %ebx, (%r9,%rsi,4)
    decl    %esi
    jmp     .Law_sort_inner
.Law_place:
    movl    %r11d, (%r8,%rsi,4)
    movl    %edx, (%r9,%rsi,4)
    incl    %ecx
    jmp     .Law_sort_outer

.Law_sort_done:
    leaq    arrange_words(%rip), %r11
    xorl    %ecx, %ecx              # 单词下标
    xorl    %edx, %edx              # 输出下标
.Law_build_outer:
    cmpl    %r10d, %ecx
    jge     .Law_build_done
    testl   %ecx, %ecx
    jz      .Law_no_space
    movb    $32, (%r11,%rdx)        # ' '
    incl    %edx
.Law_no_space:
    movl    (%r8,%rcx,4), %esi      # 起始位置
    movl    (%r9,%rcx,4), %eax
    addl    %esi, %eax              # 结束位置
.Law_copy_word:
    cmpl    %eax, %esi
    jge     .Law_word_done
    movb    (%rdi,%rsi), %bl
    cmpb    $65, %bl                # 'A'
    jb      .Law_store_char
    cmpb    $90, %bl                # 'Z'
    ja      .Law_store_char
    addb    $32, %bl                # 转小写
.Law_store_char:
    movb    %bl, (%r11,%rdx)
    incl    %edx
    incl    %esi
    jmp     .Law_copy_word
.Law_word_done:
    incl    %ecx
    jmp     .Law_build_outer

.Law_build_done:
    movb    $0, (%r11,%rdx)
    movb    (%r11), %al
    cmpb    $97, %al                # 'a'
    jb      .Law_ret
    cmpb    $122, %al               # 'z'
    ja      .Law_ret
    subb    $32, %al                # 首字母大写
    movb    %al, (%r11)
.Law_ret:
    movq    %r11, %rax
    popq    %rbx
    ret
    .size   arrangeWords, .-arrangeWords

    .bss
arrange_words:
    .zero   100016
arrange_starts:
    .zero   200020
arrange_lens:
    .zero   200020

    .section .note.GNU-stack,"",@progbits