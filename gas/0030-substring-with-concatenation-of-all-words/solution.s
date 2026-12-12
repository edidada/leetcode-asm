# LeetCode 30. Substring with Concatenation of All Words
# int *findSubstring(char *s, char **words, int wordsSize, int *returnSize)
#
# 令 L = words[0] 长度、need = L * wordsSize。逐个起点 i 检查窗口 s[i, i+need)：
# 依次切出 wordsSize 段长度 L 的子串，在 words 里找一段未被占用的相同词并标记，
# 全部命中就记录 i。复杂度 O(n · wordsSize · L)，结果按 i 升序。
#
# System V AMD64 ABI: rdi = s, rsi = words, edx = wordsSize, rcx = returnSize

    .bss
    .align 8
.Lfw_used:
    .zero 5000
.Lfw_out:
    .zero 32768
.Lfw_cnt:
    .zero 4

    .text
    .globl findSubstring
    .type findSubstring, @function
findSubstring:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $32, %rsp

    movq    %rdi, %r12              # s
    movq    %rsi, %r13              # words
    movl    %edx, %r14d             # wordsSize
    movq    %rcx, %r15              # returnSize
    movl    $0, .Lfw_cnt(%rip)
    movl    $0, .Lfw_out(%rip)

    testl   %r14d, %r14d
    jz      .Lno_result

    movq    (%r13), %rax            # words[0]
    xorl    %ecx, %ecx
.Llenw:
    cmpb    $0, (%rax,%rcx)
    je      .Llenw_done
    incl    %ecx
    jmp     .Llenw
.Llenw_done:
    movl    %ecx, (%rsp)            # L
    testl   %ecx, %ecx
    jz      .Lno_result

    xorl    %eax, %eax              # n
.Llens:
    cmpb    $0, (%r12,%rax)
    je      .Llens_done
    incl    %eax
    jmp     .Llens
.Llens_done:
    movl    %eax, 4(%rsp)           # n

    movl    %r14d, %edx
    imull   %ecx, %edx              # need
    cmpl    %edx, %eax
    jl      .Lno_result
    movl    %edx, 8(%rsp)

    xorl    %r8d, %r8d              # i
.Li_loop:
    movl    4(%rsp), %eax
    subl    8(%rsp), %eax
    cmpl    %eax, %r8d
    jg      .Lfinish

    leaq    .Lfw_used(%rip), %rdi
    xorl    %eax, %eax
    movl    %r14d, %ecx
    rep stosb

    xorl    %r9d, %r9d              # t
.Lt_loop:
    cmpl    %r14d, %r9d
    jge     .Lhit
    movl    (%rsp), %eax
    imull   %r9d, %eax
    addl    %r8d, %eax              # pos
    movl    %eax, 12(%rsp)
    xorl    %r10d, %r10d            # 在 words 中查找
.Lw_loop:
    cmpl    %r14d, %r10d
    jge     .Lmiss
    leaq    .Lfw_used(%rip), %rax
    movslq  %r10d, %rcx
    cmpb    $0, (%rax,%rcx)
    jne     .Lw_next
    movq    (%r13,%rcx,8), %rax     # words[w]
    movslq  12(%rsp), %rcx
    xorl    %edx, %edx
.Lcmp:
    cmpl    (%rsp), %edx
    jge     .Lmatched
    movslq  %edx, %rdi
    addq    %rcx, %rdi              # pos + k
    movzbl  (%r12,%rdi), %esi
    movslq  %edx, %rdi
    cmpb    (%rax,%rdi), %sil
    jne     .Lw_next
    incl    %edx
    jmp     .Lcmp
.Lmatched:
    leaq    .Lfw_used(%rip), %rax
    movslq  %r10d, %rcx
    movb    $1, (%rax,%rcx)
    incl    %r9d
    jmp     .Lt_loop
.Lw_next:
    incl    %r10d
    jmp     .Lw_loop
.Lmiss:
    incl    %r8d
    jmp     .Li_loop

.Lhit:
    movl    .Lfw_cnt(%rip), %eax
    leaq    .Lfw_out(%rip), %rcx
    movslq  %eax, %rdx
    movl    %r8d, (%rcx,%rdx,4)
    incl    %eax
    movl    %eax, .Lfw_cnt(%rip)
    incl    %r8d
    jmp     .Li_loop

.Lfinish:
    movl    .Lfw_cnt(%rip), %eax
    movl    %eax, (%r15)
    leaq    .Lfw_out(%rip), %rax
    jmp     .Ldone

.Lno_result:
    movl    $0, (%r15)
    leaq    .Lfw_out(%rip), %rax

.Ldone:
    addq    $32, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size findSubstring, .-findSubstring

    .section .note.GNU-stack,"",@progbits
