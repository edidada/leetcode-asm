# LeetCode 781. Rabbits in Forest
# int numRabbits(int *answers, int answersSize)
#
# 同一个答案 r 的兔子至少 r+1 只一组；计数 c 需要 ceil(c/(r+1)) 组。
#
# System V AMD64 ABI: rdi = answers, esi = answersSize, 返回值 eax

    .text
    .globl  numRabbits
    .type   numRabbits, @function
numRabbits:
    pushq   %rbx
    leaq    cnt(%rip), %rbx
    xorl    %eax, %eax
    movl    $1001, %ecx
.Lnr_clr:
    movl    $0, (%rbx,%rax,4)
    incl    %eax
    cmpl    %ecx, %eax
    jb      .Lnr_clr

    xorl    %ecx, %ecx
.Lnr_cnt:
    cmpl    %esi, %ecx
    jge     .Lnr_sum
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %eax
    incl    (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lnr_cnt

    xorl    %r8d, %r8d
    xorl    %ecx, %ecx
.Lnr_sum:
    movl    $0, %ecx
    xorl    %r9d, %r9d
.Lnr_sl:
    cmpl    $1001, %ecx
    jge     .Lnr_done
    movl    (%rbx,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lnr_next
    leal    1(%rcx), %r10d
    # groups = (eax + r10 - 1) / r10
    leal    -1(%rax,%r10), %edx
    movl    %edx, %eax
    xorl    %edx, %edx
    divl    %r10d
    imull   %r10d, %eax
    addl    %eax, %r9d
.Lnr_next:
    incl    %ecx
    jmp     .Lnr_sl
.Lnr_done:
    movl    %r9d, %eax
    popq    %rbx
    ret
    .size   numRabbits, .-numRabbits

    .bss
    .align  4
cnt:
    .zero   4004

    .section .note.GNU-stack,"",@progbits
