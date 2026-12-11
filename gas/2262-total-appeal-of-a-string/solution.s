# LeetCode 2262. Total Appeal of A String
# long long appealSum(char *s)
# 对每个位置 i，计算有多少个子串在该位置第一次出现字符 s[i]：
# 左侧有 i-last[c] 种，右侧有 n-i 种。累加所有字符的贡献。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  appealSum
    .type   appealSum, @function
appealSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12
    leaq    ap_last(%rip), %rbx

    # n = strlen(s)
    xorl    %r13d, %r13d
.Las_len_loop:
    cmpb    $0, (%r12,%r13)
    je      .Las_len_done
    incq    %r13
    jmp     .Las_len_loop
.Las_len_done:
    # last[c] = -1
    movl    $26, %ecx
.Las_init:
    decl    %ecx
    movl    $-1, (%rbx,%rcx,4)
    testl   %ecx, %ecx
    jnz     .Las_init

    xorl    %r8d, %r8d              # i
    xorl    %r9d, %r9d              # answer
.Las_loop:
    cmpq    %r13, %r8
    jge     .Las_done
    movzbl  (%r12,%r8), %ecx
    subl    $97, %ecx               # 'a'
    movslq  (%rbx,%rcx,4), %rdx
    movq    %r8, %r10
    subq    %rdx, %r10              # i - last[c]
    movq    %r13, %r11
    subq    %r8, %r11               # n - i
    imulq   %r11, %r10
    addq    %r10, %r9
    movl    %r8d, (%rbx,%rcx,4)
    incq    %r8
    jmp     .Las_loop

.Las_done:
    movq    %r9, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   appealSum, .-appealSum

    .bss
    .align  4
ap_last:
    .zero   104

    .section .note.GNU-stack,"",@progbits