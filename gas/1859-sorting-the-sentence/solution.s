# LeetCode 1859. Sorting the Sentence
# char *sortSentence(char *s)
# 每个单词末尾的数字就是它在结果中的位置。先记录每个单词的指针和长度，
# 再按数字顺序拼接（去掉末尾数字）到静态缓冲区。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = 静态缓冲区指针

    .text
    .globl  sortSentence
    .type   sortSentence, @function
sortSentence:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    leaq    ss_ptrs(%rip), %r15
    leaq    ss_lens(%rip), %rbx
    xorl    %r13d, %r13d            # 扫描下标

    xorl    %eax, %eax              # 清空指针表，避免复用上一次调用
.Lss_clear:
    cmpl    $10, %eax
    jge     .Lss_scan
    movq    $0, (%r15,%rax,8)
    incl    %eax
    jmp     .Lss_clear

.Lss_scan:
    movzbl  (%r12,%r13), %eax
    testb   %al, %al
    jz      .Lss_build
    cmpb    $32, %al                # ' '
    je      .Lss_skip_space
    movl    %r13d, %r14d            # 单词起点
.Lss_advance:
    movzbl  (%r12,%r13), %eax
    testb   %al, %al
    jz      .Lss_word_end
    cmpb    $32, %al
    je      .Lss_word_end
    incl    %r13d
    jmp     .Lss_advance

.Lss_word_end:
    leal    -1(%r13), %ecx          # 末尾数字的位置
    movzbl  (%r12,%rcx), %edx
    subl    $48, %edx               # 序号 1..9
    leaq    (%r12,%r14), %rax       # 单词指针
    movq    %rax, (%r15,%rdx,8)
    movl    %ecx, %eax
    subl    %r14d, %eax             # 单词长度（不含数字）
    movl    %eax, (%rbx,%rdx,4)
    jmp     .Lss_scan               # r13 指向空格或 NUL

.Lss_skip_space:
    incl    %r13d
    jmp     .Lss_scan

.Lss_build:
    leaq    ss_buffer(%rip), %r8
    xorl    %ecx, %ecx              # 输出下标
    movl    $1, %edx                # 序号从 1 开始
.Lss_bloop:
    movq    (%r15,%rdx,8), %rsi
    testq   %rsi, %rsi
    jz      .Lss_done
    testl   %ecx, %ecx
    jz      .Lss_no_space
    movb    $32, (%r8,%rcx)
    incl    %ecx
.Lss_no_space:
    movl    (%rbx,%rdx,4), %r10d
    xorl    %r11d, %r11d
.Lss_copyloop:
    cmpl    %r10d, %r11d
    jge     .Lss_next_word
    movb    (%rsi,%r11), %al
    movb    %al, (%r8,%rcx)
    incl    %ecx
    incl    %r11d
    jmp     .Lss_copyloop
.Lss_next_word:
    incl    %edx
    jmp     .Lss_bloop

.Lss_done:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   sortSentence, .-sortSentence

    .bss
    .align  8
ss_ptrs:
    .zero   80
ss_lens:
    .zero   40
ss_buffer:
    .zero   512

    .section .note.GNU-stack,"",@progbits