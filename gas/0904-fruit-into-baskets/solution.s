# LeetCode 904. Fruit Into Baskets
# int totalFruit(int *fruits, int fruitsSize)
#
# 滑动窗口 + 计数表，窗口内水果种类不超过 2。
#
# System V AMD64 ABI: rdi = fruits, esi = fruitsSize, 返回值 eax

    .text
    .globl  totalFruit
    .type   totalFruit, @function
totalFruit:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d

    leaq    cnt(%rip), %rdi
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Ltf_clr:
    cmpl    $100000, %ecx
    jge     .Ltf_clrd
    movl    $0, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Ltf_clr
.Ltf_clrd:
    xorl    %r13d, %r13d            # 左边界
    xorl    %r14d, %r14d            # 种类数
    xorl    %r15d, %r15d            # 最优
    xorl    %ebp, %ebp              # 右指针
.Ltf_slide:
    cmpl    %r12d, %ebp
    jge     .Ltf_done
    movslq  %ebp, %rax
    movl    (%rbx,%rax,4), %ecx     # 水果种类
    leaq    cnt(%rip), %rdi
    movslq  %ecx, %rdx
    movl    (%rdi,%rdx,4), %eax
    testl   %eax, %eax
    jnz     .Ltf_inc
    incl    %r14d
.Ltf_inc:
    incl    (%rdi,%rdx,4)
.Ltf_trim:
    cmpl    $2, %r14d
    jle     .Ltf_upd
    movslq  %r13d, %rax
    movl    (%rbx,%rax,4), %ecx
    leaq    cnt(%rip), %rdi
    movslq  %ecx, %rdx
    decl    (%rdi,%rdx,4)
    cmpl    $0, (%rdi,%rdx,4)
    jne     .Ltf_lf
    decl    %r14d
.Ltf_lf:
    incl    %r13d
    jmp     .Ltf_trim
.Ltf_upd:
    movl    %ebp, %eax
    subl    %r13d, %eax
    incl    %eax
    cmpl    %r15d, %eax
    jle     .Ltf_rn
    movl    %eax, %r15d
.Ltf_rn:
    incl    %ebp
    jmp     .Ltf_slide
.Ltf_done:
    movl    %r15d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   totalFruit, .-totalFruit

    .bss
    .align  4
cnt:
    .zero   400000

    .section .note.GNU-stack,"",@progbits