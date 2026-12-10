# LeetCode 1678. Goal Parser Interpretation
# char *interpret(char *command)
# 逐字符解析：G 输出 G，() 输出 o，(al) 输出 al。结果写入静态缓冲区。
#
# System V AMD64 ABI: rdi = command, 返回值 rax

    .text
    .globl  interpret
    .type   interpret, @function
interpret:
    leaq    interpret_buffer(%rip), %r8
    xorl    %r9d, %r9d              # input index
    xorl    %r10d, %r10d            # output index

.Lin_loop:
    movb    (%rdi,%r9), %al
    testb   %al, %al
    jz      .Lin_done
    cmpb    $71, %al                # 'G'
    jne     .Lin_paren
    movb    %al, (%r8,%r10)
    incl    %r9d
    incl    %r10d
    jmp     .Lin_loop

.Lin_paren:
    # 当前字符是左括号，检查下一个字符
    movb    1(%rdi,%r9), %al
    cmpb    $41, %al                # ')'
    jne     .Lin_al
    movb    $111, (%r8,%r10)        # 'o'
    addl    $2, %r9d
    incl    %r10d
    jmp     .Lin_loop

.Lin_al:
    movb    $97, (%r8,%r10)         # 'a'
    movb    $108, 1(%r8,%r10)       # 'l'
    addl    $4, %r9d
    addl    $2, %r10d
    jmp     .Lin_loop

.Lin_done:
    movb    $0, (%r8,%r10)
    movq    %r8, %rax
    ret
    .size   interpret, .-interpret

    .bss
interpret_buffer:
    .zero   128

    .section .note.GNU-stack,"",@progbits