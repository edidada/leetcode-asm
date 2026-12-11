# LeetCode 2288. Apply Discount to Prices
# char *discountPrices(char *sentence, int discount)
# 按空格切分单词。若单词形如 '$' + 若干数字，则它是一个价格：
#   折后价（美元） = value * (100 - discount) / 100
# 由于 value 和百分比都是整数，可以直接用「美分」计算：
#   cents = value * (100 - discount)，再输出 dollars.cents（两位小数）。
# 其他单词原样复制。结果写入静态缓冲区。
#
# System V AMD64 ABI: rdi = sentence, esi = discount, 返回值 rax

    .text
    .globl  discountPrices
    .type   discountPrices, @function
discountPrices:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # sentence
    movl    %esi, %r15d             # discount

    xorl    %r14d, %r14d
.Ldp_len:
    cmpb    $0, (%rbx,%r14)
    je      .Ldp_len_done
    incl    %r14d
    jmp     .Ldp_len

.Ldp_len_done:
    leaq    discount_output(%rip), %r12
    xorl    %r13d, %r13d            # i = 0

.Ldp_word_loop:
    cmpl    %r14d, %r13d
    jge     .Ldp_finish

    movl    %r13d, %ecx
.Ldp_find_end:
    cmpl    %r14d, %ecx
    jge     .Ldp_end_found
    cmpb    $32, (%rbx,%rcx)        # ' '
    je      .Ldp_end_found
    incl    %ecx
    jmp     .Ldp_find_end

.Ldp_end_found:
    movl    %ecx, %ebp              # j = 单词结束位置

    # 价格必须以 '$' 开头，且后面至少有一位数字
    cmpb    $36, (%rbx,%r13)        # '$'
    jne     .Ldp_copy_word
    leal    1(%r13), %eax
    cmpl    %eax, %ebp
    jle     .Ldp_copy_word

    movl    %eax, %ecx
.Ldp_check_digits:
    cmpl    %ebp, %ecx
    jge     .Ldp_price
    movzbl  (%rbx,%rcx), %eax
    cmpb    $48, %al                # '0'
    jb      .Ldp_copy_word
    cmpb    $57, %al                # '9'
    ja      .Ldp_copy_word
    incl    %ecx
    jmp     .Ldp_check_digits

.Ldp_price:
    xorl    %eax, %eax
    leal    1(%r13), %ecx
.Ldp_parse:
    cmpl    %ebp, %ecx
    jge     .Ldp_parsed
    imulq   $10, %rax, %rax
    movzbl  (%rbx,%rcx), %edx
    subl    $48, %edx               # '0'
    addq    %rdx, %rax
    incl    %ecx
    jmp     .Ldp_parse

.Ldp_parsed:
    movl    $100, %r9d
    subl    %r15d, %r9d             # 100 - discount
    imulq   %r9, %rax               # cents

    xorl    %edx, %edx
    movl    $100, %r10d
    divq    %r10                    # rax = dollars, rdx = 分
    movq    %rdx, %r11              # 保存两位小数部分

    movb    $36, (%r12)             # '$'
    incq    %r12

    leaq    discount_digits(%rip), %r8
    xorl    %ecx, %ecx
    testq   %rax, %rax
    jnz     .Ldp_div_loop
    movb    $48, (%r8)              # '0'
    movl    $1, %ecx
    jmp     .Ldp_emit_dollars

.Ldp_div_loop:
    testq   %rax, %rax
    jz      .Ldp_emit_dollars
    xorl    %edx, %edx
    movl    $10, %r10d
    divq    %r10
    addb    $48, %dl                # '0'
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    jmp     .Ldp_div_loop

.Ldp_emit_dollars:
    movl    %ecx, %edx
    decl    %edx
.Ldp_emit_digit:
    testl   %edx, %edx
    js      .Ldp_after_dollars
    movzbl  (%r8,%rdx), %eax
    movb    %al, (%r12)
    incq    %r12
    decl    %edx
    jmp     .Ldp_emit_digit

.Ldp_after_dollars:
    movb    $46, (%r12)             # '.'
    incq    %r12

    movq    %r11, %rax
    xorl    %edx, %edx
    movl    $10, %r10d
    divq    %r10                    # rax = 十位, rdx = 个位
    addb    $48, %al
    movb    %al, (%r12)
    incq    %r12
    addb    $48, %dl
    movb    %dl, (%r12)
    incq    %r12
    jmp     .Ldp_next_word

.Ldp_copy_word:
    movl    %r13d, %edx
.Ldp_copy_loop:
    cmpl    %ebp, %edx
    jge     .Ldp_next_word
    movzbl  (%rbx,%rdx), %eax
    movb    %al, (%r12)
    incq    %r12
    incl    %edx
    jmp     .Ldp_copy_loop

.Ldp_next_word:
    cmpl    %r14d, %ebp
    jge     .Ldp_finish
    movb    $32, (%r12)             # ' '
    incq    %r12
    leal    1(%rbp), %r13d
    jmp     .Ldp_word_loop

.Ldp_finish:
    movb    $0, (%r12)
    leaq    discount_output(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   discountPrices, .-discountPrices

    .bss
discount_output:
    .zero   1000000
discount_digits:
    .zero   24

    .section .note.GNU-stack,"",@progbits