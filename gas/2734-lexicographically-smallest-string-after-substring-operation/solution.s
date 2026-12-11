# LeetCode 2734. Lexicographically Smallest String After Substring Operation
# char *smallestString(char *s)
# 找到第一个非 'a' 字符，从它开始连续递减，直到遇到 'a' 或串尾。
# 若全是 'a'，把最后一个字符改成 'z'。原地修改并返回原指针。
#
# System V AMD64 ABI: rdi = s，返回值 rax

    .text
    .globl  smallestString
    .type   smallestString, @function
smallestString:
    movq    %rdi, %rax
    xorl    %ecx, %ecx

.Lss_find:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lss_all_a
    cmpb    $97, %dl                # 'a'
    jne     .Lss_decrement
    incl    %ecx
    jmp     .Lss_find

.Lss_decrement:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lss_done
    cmpb    $97, %dl
    je      .Lss_done
    decb    (%rdi,%rcx)
    incl    %ecx
    jmp     .Lss_decrement

.Lss_all_a:
    testl   %ecx, %ecx
    jz      .Lss_done
    decl    %ecx
    movb    $122, (%rdi,%rcx)       # 'z'
.Lss_done:
    ret
    .size   smallestString, .-smallestString

    .section .note.GNU-stack,"",@progbits