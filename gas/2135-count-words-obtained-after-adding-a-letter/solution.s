# LeetCode 2135. Count Words Obtained After Adding a Letter
# int wordCount(char **startWords, int startWordsSize,
#               char **targetWords, int targetWordsSize)
# 把每个单词转成 26 位字母掩码。startWords 的掩码放入哈希表；
# 对每个 target 尝试去掉任意一个字母，若结果在表中则计数。
#
# System V AMD64 ABI: rdi = startWords, esi = startWordsSize,
#                     rdx = targetWords, ecx = targetWordsSize

    .text
    .globl  wordCount
    .type   wordCount, @function
wordCount:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # startWords
    movl    %esi, %r13d             # startWordsSize
    movq    %rdx, %r14              # targetWords
    movl    %ecx, %r15d             # targetWordsSize

    # 清空哈希表
    leaq    mask_table(%rip), %rdi
    xorl    %eax, %eax
    movl    $262144, %ecx
    cld
    rep stosq

    # 插入所有 start 掩码
    xorl    %ebx, %ebx
.Lwc_insert_loop:
    cmpl    %r13d, %ebx
    jge     .Lwc_insert_done
    movq    (%r12,%rbx,8), %rdi
    call    .Lword_mask
    movq    %rax, %r8               # 掩码

    movq    %rax, %rdx
    movabsq $0x9E3779B97F4A7C15, %rcx
    imulq   %rcx, %rdx
    shrq    $46, %rdx               # 18 位哈希值
    leaq    mask_table(%rip), %r9

.Lwc_probe:
    movq    (%r9,%rdx,8), %rcx
    testq   %rcx, %rcx
    jz      .Lwc_place
    leaq    1(%r8), %rsi
    cmpq    %rsi, %rcx
    je      .Lwc_next_word
    incq    %rdx
    andq    $262143, %rdx
    jmp     .Lwc_probe

.Lwc_place:
    leaq    1(%r8), %rsi
    movq    %rsi, (%r9,%rdx,8)

.Lwc_next_word:
    incl    %ebx
    jmp     .Lwc_insert_loop

.Lwc_insert_done:
    xorl    %ebx, %ebx              # target 下标
    xorl    %r13d, %r13d            # 答案

.Lwc_target_loop:
    cmpl    %r15d, %ebx
    jge     .Lwc_target_done
    movq    (%r14,%rbx,8), %rdi
    call    .Lword_mask
    movl    %eax, %r8d              # target 掩码
    movl    %eax, %r10d             # 待尝试删除的位

.Lwc_bit_loop:
    testl   %r10d, %r10d
    jz      .Lwc_next_target
    bsfl    %r10d, %ecx
    btrl    %ecx, %r10d
    movl    %r8d, %eax
    btrl    %ecx, %eax              # 去掉一个字母后的掩码

    movq    %rax, %rdx
    movabsq $0x9E3779B97F4A7C15, %rcx
    imulq   %rcx, %rdx
    shrq    $46, %rdx
    leaq    mask_table(%rip), %r9

.Lwc_query:
    movq    (%r9,%rdx,8), %rcx
    testq   %rcx, %rcx
    jz      .Lwc_bit_loop
    leaq    1(%rax), %rsi
    cmpq    %rsi, %rcx
    je      .Lwc_found
    incq    %rdx
    andq    $262143, %rdx
    jmp     .Lwc_query

.Lwc_found:
    incl    %r13d
    jmp     .Lwc_next_target

.Lwc_next_target:
    incl    %ebx
    jmp     .Lwc_target_loop

.Lwc_target_done:
    movl    %r13d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   wordCount, .-wordCount

# 计算字符串的 26 位掩码；rdi = 字符串，返回 eax = 掩码
.Lword_mask:
    xorl    %eax, %eax
.Lwm_loop:
    movzbl  (%rdi), %ecx
    testb   %cl, %cl
    jz      .Lwm_done
    subl    $97, %ecx               # 'a'
    btsl    %ecx, %eax
    incq    %rdi
    jmp     .Lwm_loop
.Lwm_done:
    ret

    .bss
    .align  8
mask_table:
    .zero   2097152

    .section .note.GNU-stack,"",@progbits