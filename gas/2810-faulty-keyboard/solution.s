# LeetCode 2810. Faulty Keyboard
# char *finalString(char *s)
# 顺序输入字符；遇到 'i' 时把当前已输入的字符串反转，其余字符直接追加。
# 结果写入静态缓冲区并返回。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = 缓冲区地址

    .text
    .globl  finalString
    .type   finalString, @function
finalString:
    leaq    faulty_buffer(%rip), %r8
    xorl    %eax, %eax              # 当前长度

.Lfk_loop:
    movzbl  (%rdi), %ecx
    testb   %cl, %cl
    jz      .Lfk_done
    cmpb    $105, %cl               # 'i'
    je      .Lfk_reverse

    movb    %cl, (%r8,%rax)
    incl    %eax
    incq    %rdi
    jmp     .Lfk_loop

.Lfk_reverse:
    xorl    %ecx, %ecx              # left
    leal    -1(%rax), %edx          # right
.Lfk_rev_loop:
    cmpl    %edx, %ecx
    jge     .Lfk_rev_done
    movzbl  (%r8,%rcx), %r9d
    movzbl  (%r8,%rdx), %r10d
    movb    %r10b, (%r8,%rcx)
    movb    %r9b, (%r8,%rdx)
    incl    %ecx
    decl    %edx
    jmp     .Lfk_rev_loop
.Lfk_rev_done:
    incq    %rdi
    jmp     .Lfk_loop

.Lfk_done:
    movb    $0, (%r8,%rax)
    movq    %r8, %rax
    ret
    .size   finalString, .-finalString

    .bss
faulty_buffer:
    .zero   1024

    .section .note.GNU-stack,"",@progbits