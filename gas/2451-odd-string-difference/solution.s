# LeetCode 2451. Odd String Difference
# char *oddString(char **words, int wordsSize)
# 比较相邻字符差分的签名：找出与其他单词签名都不同的那个单词。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 rax

    .text
# rdi = 单词 a, rsi = 单词 b, edx = 长度 -> eax = 1 表示差分签名不同
.Low_sigdiff:
    xorl    %ecx, %ecx
.Low_loop:
    leal    -1(%rdx), %eax
    cmpl    %eax, %ecx
    jge     .Low_same
    movzbl  1(%rdi,%rcx), %eax
    movzbl  (%rdi,%rcx), %r8d
    subl    %r8d, %eax
    movzbl  1(%rsi,%rcx), %r9d
    movzbl  (%rsi,%rcx), %r8d
    subl    %r8d, %r9d
    cmpl    %r9d, %eax
    jne     .Low_diff
    incl    %ecx
    jmp     .Low_loop
.Low_same:
    xorl    %eax, %eax
    ret
.Low_diff:
    movl    $1, %eax
    ret

    .globl  oddString
    .type   oddString, @function
oddString:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx              # words
    movl    %esi, %ebp              # wordsSize
    movq    (%rbx), %r12            # words[0]

    # 求单词长度（所有单词等长）
    xorl    %r13d, %r13d
.Low_len:
    cmpb    $0, (%r12,%r13)
    je      .Low_len_done
    incl    %r13d
    jmp     .Low_len
.Low_len_done:
    # 找第一个与 words[0] 签名不同的单词
    movl    $1, %r14d
.Low_find_j:
    cmpl    %ebp, %r14d
    jge     .Low_no_j
    movq    %r12, %rdi
    movq    (%rbx,%r14,8), %rsi
    movl    %r13d, %edx
    call    .Low_sigdiff
    testl   %eax, %eax
    jnz     .Low_found_j
    incl    %r14d
    jmp     .Low_find_j

.Low_found_j:
    # 若还有其他单词与 words[0] 签名相同，则 words[j] 唯一；否则 words[0] 唯一
    movl    $1, %r15d
.Low_find_k:
    cmpl    %ebp, %r15d
    jge     .Low_choose_zero
    cmpl    %r14d, %r15d
    je      .Low_k_next
    movq    %r12, %rdi
    movq    (%rbx,%r15,8), %rsi
    movl    %r13d, %edx
    call    .Low_sigdiff
    testl   %eax, %eax
    jz      .Low_choose_j
.Low_k_next:
    incl    %r15d
    jmp     .Low_find_k

.Low_choose_zero:
    movq    %r12, %rax
    jmp     .Low_copy
.Low_choose_j:
    movq    (%rbx,%r14,8), %rax
    jmp     .Low_copy
.Low_no_j:
    movq    %r12, %rax

.Low_copy:
    leaq    ow_buf(%rip), %rdi
    xorl    %ecx, %ecx
.Low_copy_loop:
    movzbl  (%rax,%rcx), %edx
    movb    %dl, (%rdi,%rcx)
    testb   %dl, %dl
    jz      .Low_copy_done
    incl    %ecx
    jmp     .Low_copy_loop
.Low_copy_done:
    movq    %rdi, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   oddString, .-oddString

    .bss
    .align  8
ow_buf:
    .zero   256

    .section .note.GNU-stack,"",@progbits