# LeetCode 1717. Maximum Score From Removing Substrings
# int maximumGain(char *s, int x, int y)
# 贪心：先移除价值更高的子串（"ab" 得 x，"ba" 得 y），
# 用栈完成线性删除，再在剩余字符上移除另一种子串。
#
# System V AMD64 ABI: rdi = s, esi = x, edx = y, 返回值 eax

    .text
    .globl  maximumGain
    .type   maximumGain, @function
maximumGain:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    # 选择先删除价值更高的组合
    cmpl    %edx, %esi
    jl      .Lmg_ba_first
    movl    $97, %r8d               # 第一组：ab，收益 x
    movl    $98, %r9d
    movl    %esi, %r10d
    movl    %edx, %r11d
    jmp     .Lmg_pass1
.Lmg_ba_first:
    movl    $98, %r8d               # 第一组：ba，收益 y
    movl    $97, %r9d
    movl    %edx, %r10d
    movl    %esi, %r11d

.Lmg_pass1:
    leaq    mg_stack(%rip), %rbx
    xorl    %r13d, %r13d            # 栈长度
    xorl    %r12d, %r12d            # 得分
.Lmg_p1_loop:
    movzbl  (%rdi), %eax
    testl   %eax, %eax
    jz      .Lmg_p1_done
    testl   %r13d, %r13d
    jz      .Lmg_p1_push
    movl    %r13d, %ecx
    decl    %ecx
    movzbl  (%rbx,%rcx), %ecx
    cmpl    %r8d, %ecx
    jne     .Lmg_p1_push
    cmpl    %r9d, %eax
    jne     .Lmg_p1_push
    decl    %r13d
    addl    %r10d, %r12d
    incq    %rdi
    jmp     .Lmg_p1_loop
.Lmg_p1_push:
    movb    %al, (%rbx,%r13)
    incl    %r13d
    incq    %rdi
    jmp     .Lmg_p1_loop

.Lmg_p1_done:
    # 在剩余栈内容上删除第二组子串
    movl    %r13d, %r14d
    xchgb   %r9b, %r8b
    movl    %r11d, %r10d
    xorl    %ecx, %ecx              # 读下标
    xorl    %r13d, %r13d            # 写下标
.Lmg_p2_loop:
    cmpl    %r14d, %ecx
    jge     .Lmg_done
    movzbl  (%rbx,%rcx), %eax
    incl    %ecx
    testl   %r13d, %r13d
    jz      .Lmg_p2_push
    movl    %r13d, %edx
    decl    %edx
    movzbl  (%rbx,%rdx), %edx
    cmpl    %r8d, %edx
    jne     .Lmg_p2_push
    cmpl    %r9d, %eax
    jne     .Lmg_p2_push
    decl    %r13d
    addl    %r10d, %r12d
    jmp     .Lmg_p2_loop
.Lmg_p2_push:
    movb    %al, (%rbx,%r13)
    incl    %r13d
    jmp     .Lmg_p2_loop

.Lmg_done:
    movl    %r12d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumGain, .-maximumGain

    .bss
mg_stack:
    .zero   100005

    .section .note.GNU-stack,"",@progbits