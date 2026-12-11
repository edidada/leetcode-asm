# LeetCode 2696. Minimum String Length After Removing Substrings
# int minLength(char *s)
# 用字符栈扫描：若当前字符能与栈顶组成 "AB" 或 "CD"，就弹出栈顶；
# 否则把当前字符入栈。最终栈的大小就是答案。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minLength
    .type   minLength, @function
minLength:
    leaq    minlength_stack(%rip), %r8
    xorl    %eax, %eax              # 栈大小

.Lml_loop:
    movzbl  (%rdi), %ecx
    testb   %cl, %cl
    jz      .Lml_done

    testl   %eax, %eax
    jz      .Lml_push

    movzbl  -1(%r8,%rax), %edx      # 栈顶字符
    cmpb    $65, %dl                # 'A'
    jne     .Lml_check_cd
    cmpb    $66, %cl                # 'B'
    je      .Lml_pop
.Lml_check_cd:
    cmpb    $67, %dl                # 'C'
    jne     .Lml_push
    cmpb    $68, %cl                # 'D'
    je      .Lml_pop

.Lml_push:
    movb    %cl, (%r8,%rax)
    incl    %eax
    incq    %rdi
    jmp     .Lml_loop

.Lml_pop:
    decl    %eax
    incq    %rdi
    jmp     .Lml_loop

.Lml_done:
    ret
    .size   minLength, .-minLength

    .bss
minlength_stack:
    .zero   100001

    .section .note.GNU-stack,"",@progbits