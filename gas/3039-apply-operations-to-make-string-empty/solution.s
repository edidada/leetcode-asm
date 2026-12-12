# LeetCode 3039. Apply Operations to Make String Empty
# char *lastNonEmptyString(char *s)
# 每轮删除每种字符当前最靠前的出现位置。最后一轮之前保留下来的，
# 正是出现次数等于最大频次的字符，且每个字符只剩最后一次出现。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  lastNonEmptyString
    .type   lastNonEmptyString, @function
lastNonEmptyString:
    movq    %rdi, %r8               # s
    leaq    lne_cnt(%rip), %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosl                       # 清零频次
    leaq    lne_last(%rip), %rdi
    movl    $26, %ecx
    rep stosl                       # 清零最后出现位置

    xorl    %ecx, %ecx
    xorl    %r9d, %r9d              # 最大频次
.Llne_count:
    movzbl  (%r8,%rcx), %eax
    testl   %eax, %eax
    jz      .Llne_build
    subl    $97, %eax               # 'a'
    leaq    lne_cnt(%rip), %rdi
    incl    (%rdi,%rax,4)
    movl    (%rdi,%rax,4), %edx
    cmpl    %r9d, %edx
    jle     .Llne_no_update
    movl    %edx, %r9d
.Llne_no_update:
    leaq    lne_last(%rip), %rdi
    movl    %ecx, (%rdi,%rax,4)     # 记录该字符最后出现的位置
    incl    %ecx
    jmp     .Llne_count

.Llne_build:
    leaq    lne_out(%rip), %rdi
    xorl    %ecx, %ecx              # 输入下标
    xorl    %edx, %edx              # 输出长度
.Llne_build_loop:
    movzbl  (%r8,%rcx), %eax
    testl   %eax, %eax
    jz      .Llne_done
    subl    $97, %eax               # 'a'
    leaq    lne_cnt(%rip), %rsi
    cmpl    %r9d, (%rsi,%rax,4)
    jne     .Llne_build_next
    leaq    lne_last(%rip), %rsi
    cmpl    %ecx, (%rsi,%rax,4)
    jne     .Llne_build_next
    movzbl  (%r8,%rcx), %eax
    movb    %al, (%rdi,%rdx)
    incl    %edx
.Llne_build_next:
    incl    %ecx
    jmp     .Llne_build_loop

.Llne_done:
    movb    $0, (%rdi,%rdx)
    movq    %rdi, %rax
    ret
    .size   lastNonEmptyString, .-lastNonEmptyString

    .bss
    .align  4
lne_cnt:
    .zero   104
lne_last:
    .zero   104
lne_out:
    .zero   100005

    .section .note.GNU-stack,"",@progbits