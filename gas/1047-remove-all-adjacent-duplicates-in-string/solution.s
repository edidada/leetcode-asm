# LeetCode 1047. Remove All Adjacent Duplicates In String
# char *removeDuplicates(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 rax
# 结果缓冲区当栈：与栈顶相同就弹出，否则压栈

    .text
    .globl  removeDuplicates
    .type   removeDuplicates, @function
removeDuplicates:
    leaq    rad_stack(%rip), %r8
    xorl    %ecx, %ecx              # 输入下标
    xorl    %edx, %edx              # 栈深
.Lrad_loop:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lrad_done
    testl   %edx, %edx
    jz      .Lrad_push
    movl    %edx, %r10d
    decl    %r10d
    movb    (%r8,%r10), %r9b        # 栈顶字符
    cmpb    %al, %r9b
    jne     .Lrad_push
    decl    %edx                    # 相同，弹出
    jmp     .Lrad_next
.Lrad_push:
    movb    %al, (%r8,%rdx)
    incl    %edx
.Lrad_next:
    incl    %ecx
    jmp     .Lrad_loop
.Lrad_done:
    movb    $0, (%r8,%rdx)
    movq    %r8, %rax
    ret
    .size   removeDuplicates, .-removeDuplicates

    .bss
rad_stack:
    .zero   100002

    .section .note.GNU-stack,"",@progbits