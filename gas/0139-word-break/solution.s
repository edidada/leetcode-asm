# LeetCode 139. Word Break
# bool wordBreak(char *s, char **wordDict, int wordDictSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, rsi = wordDict, edx = wordDictSize
# dp[i] 表示前缀 s[0..i) 可切分：对每个单词检查 dp[i-len] 且后缀匹配

    .text
    .globl  wordBreak
    .type   wordBreak, @function
wordBreak:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # s
    movq    %rsi, %r12              # wordDict
    movl    %edx, %r13d             # wordDictSize
    xorl    %eax, %eax
.Lwb_slen:
    cmpb    $0, (%rbx,%rax)
    je      .Lwb_slen_done
    incl    %eax
    jmp     .Lwb_slen
.Lwb_slen_done:
    movl    %eax, %r14d             # len(s)
    leaq    wb_dp(%rip), %r15
    movl    %r14d, %ecx
    incl    %ecx
    xorl    %eax, %eax
.Lwb_zloop:
    movb    $0, (%r15,%rax)
    incl    %eax
    cmpl    %ecx, %eax
    jl      .Lwb_zloop
    movb    $1, (%r15)              # dp[0] = 1
    movl    $1, %r8d
.Lwb_outer:
    cmpl    %r14d, %r8d
    jg      .Lwb_fin
    xorl    %r9d, %r9d
.Lwb_wloop:
    cmpl    %r13d, %r9d
    jge     .Lwb_next_i
    movq    (%r12,%r9,8), %r10      # 当前单词
    xorl    %ecx, %ecx
.Lwb_wlen:
    cmpb    $0, (%r10,%rcx)
    je      .Lwb_wlen_done
    incl    %ecx
    jmp     .Lwb_wlen
.Lwb_wlen_done:
    cmpl    %r8d, %ecx
    jg      .Lwb_w_next             # 单词比前缀还长
    movl    %r8d, %eax
    subl    %ecx, %eax
    cmpb    $0, (%r15,%rax)
    je      .Lwb_w_next             # dp[i-len] 不可达
    movslq  %eax, %r11
    xorl    %edx, %edx
.Lwb_cmp:
    cmpl    %ecx, %edx
    jge     .Lwb_matched
    movb    (%rbx,%r11), %al
    cmpb    (%r10,%rdx), %al
    jne     .Lwb_w_next
    incq    %r11
    incl    %edx
    jmp     .Lwb_cmp
.Lwb_matched:
    movb    $1, (%r15,%r8)
    jmp     .Lwb_next_i
.Lwb_w_next:
    incl    %r9d
    jmp     .Lwb_wloop
.Lwb_next_i:
    incl    %r8d
    jmp     .Lwb_outer
.Lwb_fin:
    movzbl  (%r15,%r14), %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   wordBreak, .-wordBreak

    .bss
    .align  8
wb_dp:
    .zero   512

    .section .note.GNU-stack,"",@progbits