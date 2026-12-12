# LeetCode 3083. Existence of a Substring in a String and Its Reverse
# bool isSubstringPresent(char *s)
# 记录所有长度为 2 的子串；若某个子串的反转也出现过，返回 true。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  isSubstringPresent
    .type   isSubstringPresent, @function
isSubstringPresent:
    movq    %rdi, %r8               # s
    leaq    ssp_seen(%rip), %rdi
    xorl    %eax, %eax
    movl    $676, %ecx
    cld
    rep stosb                       # 清空 26 x 26 表

    xorl    %ecx, %ecx
.Lssp_loop:
    movzbl  (%r8,%rcx), %eax
    testl   %eax, %eax
    jz      .Lssp_no
    movzbl  1(%r8,%rcx), %edx
    testl   %edx, %edx
    jz      .Lssp_no

    movl    %eax, %r9d
    subl    $97, %r9d               # 第一个字符
    movl    %edx, %r10d
    subl    $97, %r10d              # 第二个字符

    leaq    ssp_seen(%rip), %rdi
    movl    %r9d, %eax
    imull   $26, %eax
    addl    %r10d, %eax
    movb    $1, (%rdi,%rax)         # 记录当前子串

    movl    %r10d, %eax
    imull   $26, %eax
    addl    %r9d, %eax
    cmpb    $1, (%rdi,%rax)         # 反转子串是否出现过
    je      .Lssp_yes
    incl    %ecx
    jmp     .Lssp_loop
.Lssp_yes:
    movl    $1, %eax
    ret
.Lssp_no:
    xorl    %eax, %eax
    ret
    .size   isSubstringPresent, .-isSubstringPresent

    .bss
    .align  1
ssp_seen:
    .zero   676

    .section .note.GNU-stack,"",@progbits