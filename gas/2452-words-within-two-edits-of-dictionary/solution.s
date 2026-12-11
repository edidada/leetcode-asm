# LeetCode 2452. Words Within Two Edits of Dictionary
# char **twoEditWords(char **queries, int queriesSize, char **dictionary,
#                     int dictionarySize, int *returnSize)
# 对每个查询词检查字典中是否存在逐字符差异不超过 2 的单词，
# 收集所有满足条件的查询词。
#
# System V AMD64 ABI: rdi = queries, esi = queriesSize, rdx = dictionary,
#                     ecx = dictionarySize, r8 = returnSize, 返回值 rax

    .text
# rdi = 单词 a, rsi = 单词 b -> eax = 差异字符数（最多累计到 3）
.Ltw_diff:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Ltw_loop:
    movzbl  (%rdi,%rcx), %edx
    movzbl  (%rsi,%rcx), %r8d
    cmpb    %r8b, %dl
    je      .Ltw_same
    incl    %eax
    cmpl    $3, %eax
    jge     .Ltw_done
.Ltw_same:
    testb   %dl, %dl
    jz      .Ltw_done
    testb   %r8b, %r8b
    jz      .Ltw_done
    incl    %ecx
    jmp     .Ltw_loop
.Ltw_done:
    ret

    .globl  twoEditWords
    .type   twoEditWords, @function
twoEditWords:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp
    movq    %r8, 8(%rsp)            # 保存 returnSize 指针

    movq    %rdi, %rbx              # queries
    movl    %esi, %ebp              # queriesSize
    movq    %rdx, %r12              # dictionary
    movl    %ecx, %r13d             # dictionarySize
    leaq    tw_out(%rip), %r14
    xorl    %r15d, %r15d            # 输出个数

    movl    $0, (%rsp)              # 查询词下标
.Ltw_query_loop:
    movl    (%rsp), %eax
    cmpl    %ebp, %eax
    jge     .Ltw_finish
    movl    $0, 4(%rsp)             # 字典下标
.Ltw_dict_loop:
    movl    4(%rsp), %ecx
    cmpl    %r13d, %ecx
    jge     .Ltw_query_next
    movl    (%rsp), %r10d
    movq    (%rbx,%r10,8), %rdi
    movq    (%r12,%rcx,8), %rsi
    call    .Ltw_diff
    cmpl    $2, %eax
    jg      .Ltw_dict_next

    movl    (%rsp), %edx
    movq    (%rbx,%rdx,8), %rax
    movq    %rax, (%r14,%r15,8)
    incl    %r15d
    jmp     .Ltw_query_next

.Ltw_dict_next:
    incl    4(%rsp)
    jmp     .Ltw_dict_loop
.Ltw_query_next:
    incl    (%rsp)
    jmp     .Ltw_query_loop

.Ltw_finish:
    movq    8(%rsp), %rax
    movl    %r15d, (%rax)
    movq    %r14, %rax
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   twoEditWords, .-twoEditWords

    .bss
    .align  8
tw_out:
    .zero   1024

    .section .note.GNU-stack,"",@progbits