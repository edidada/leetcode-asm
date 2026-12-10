# LeetCode 1805. Number of Different Integers in a String
# int numDifferentIntegers(char *word)
# 扫描出所有连续数字串，去掉前导零后按字符串比较去重。
# 数字可能非常长，因此不能转换成整数，只保存指针和长度。
#
# System V AMD64 ABI: rdi = word, 返回值 eax

    .text
    .globl  numDifferentIntegers
    .type   numDifferentIntegers, @function
numDifferentIntegers:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    leaq    num_lens(%rip), %r10
    leaq    num_tokens(%rip), %r11
    xorl    %r12d, %r12d            # 不同整数的个数
    xorl    %esi, %esi              # 扫描下标

.Lni_scan:
    movzbl  (%rdi,%rsi), %eax
    testb   %al, %al
    jz      .Lni_done
    cmpb    $48, %al                # '0'
    jb      .Lni_skip
    cmpb    $57, %al                # '9'
    ja      .Lni_skip

    movl    %esi, %r13d             # 数字串起点
.Lni_advance:
    movzbl  (%rdi,%rsi), %eax
    cmpb    $48, %al
    jb      .Lni_token_end
    cmpb    $57, %al
    ja      .Lni_token_end
    incl    %esi
    jmp     .Lni_advance

.Lni_token_end:
    movl    %esi, %r14d             # 终点（不含）
.Lni_trim:
    leal    1(%r13), %eax
    cmpl    %r14d, %eax
    jge     .Lni_trimmed
    cmpb    $48, (%rdi,%r13)        # 去掉前导零，保留最后一位
    jne     .Lni_trimmed
    incl    %r13d
    jmp     .Lni_trim
.Lni_trimmed:
    movl    %r14d, %r15d
    subl    %r13d, %r15d            # 长度
    leaq    (%rdi,%r13), %r8        # 数字串指针
    xorl    %ebx, %ebx              # 已记录下标

.Lni_cmp_loop:
    cmpl    %r12d, %ebx
    jge     .Lni_add
    movzwl  (%r10,%rbx,2), %eax
    cmpl    %r15d, %eax
    jne     .Lni_next_k
    movq    (%r11,%rbx,8), %rcx
    xorl    %edx, %edx
.Lni_byte_cmp:
    cmpl    %r15d, %edx
    jge     .Lni_scan               # 完全相等，重复
    movb    (%r8,%rdx), %al
    cmpb    (%rcx,%rdx), %al
    jne     .Lni_next_k
    incl    %edx
    jmp     .Lni_byte_cmp

.Lni_next_k:
    incl    %ebx
    jmp     .Lni_cmp_loop

.Lni_add:
    movq    %r8, (%r11,%r12,8)
    movw    %r15w, (%r10,%r12,2)
    incl    %r12d
    jmp     .Lni_scan

.Lni_skip:
    incl    %esi
    jmp     .Lni_scan

.Lni_done:
    movl    %r12d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   numDifferentIntegers, .-numDifferentIntegers

    .bss
    .align  8
num_tokens:
    .zero   8192
num_lens:
    .zero   2048

    .section .note.GNU-stack,"",@progbits