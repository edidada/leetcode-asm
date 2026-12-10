# LeetCode 1945. Sum of Digits of String After Convert
# int getLucky(char *s, int k)
# 先把每个字母映射为 1..26 并累加其十进制数位和（即第一次转换），
# 再对其结果重复做 k-1 次数位和。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

    .text
    .globl  getLucky
    .type   getLucky, @function
getLucky:
    movq    %rdi, %r8               # s
    xorl    %r9d, %r9d              # 数位和

.Lgl_convert:
    movzbl  (%r8), %eax
    testb   %al, %al
    jz      .Lgl_ready
    subl    $97, %eax               # 'a'
    incl    %eax                    # 字母值 1..26
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx                    # eax = v/10, edx = v%10
    addl    %eax, %r9d
    addl    %edx, %r9d
    incq    %r8
    jmp     .Lgl_convert

.Lgl_ready:
    decl    %esi                    # 第一次转换已计入
    jz      .Lgl_done

.Lgl_sums:
    movl    %r9d, %eax
    xorl    %r9d, %r9d
.Lgl_digit:
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    addl    %edx, %r9d
    testl   %eax, %eax
    jnz     .Lgl_digit
    decl    %esi
    jnz     .Lgl_sums

.Lgl_done:
    movl    %r9d, %eax
    ret
    .size   getLucky, .-getLucky

    .section .note.GNU-stack,"",@progbits