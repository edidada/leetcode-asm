# LeetCode 2047. Number of Valid Words in a Sentence
# int countValidWords(char *sentence)
# 按空格切分单词并逐字符校验：
#   - 不能含数字；
#   - 最多一个连字符，且两侧都必须是字母；
#   - 最多一个感叹号、句点或逗号，且必须在单词末尾；
#   - 其余字符只能是小写字母。
#
# System V AMD64 ABI: rdi = sentence, 返回值 eax

    .text
    .globl  countValidWords
    .type   countValidWords, @function
countValidWords:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # sentence
    xorl    %r8d, %r8d              # 合法单词数
    xorl    %r13d, %r13d            # 扫描下标
.Lcv_token:
    movzbl  (%r12,%r13), %eax
    testb   %al, %al
    jz      .Lcv_done
    cmpb    $32, %al                # ' '
    je      .Lcv_lead_space
    movl    %r13d, %r9d             # 单词起点
    movl    $1, %r14d               # 当前单词合法
    xorl    %r15d, %r15d            # 连字符数量
    xorl    %ebx, %ebx              # 标点数量
.Lcv_char:
    movzbl  (%r12,%r13), %eax
    testb   %al, %al
    jz      .Lcv_token_end
    cmpb    $32, %al
    je      .Lcv_token_end
    cmpb    $48, %al                # '0'
    jb      .Lcv_not_digit
    cmpb    $57, %al                # '9'
    jbe     .Lcv_invalid
.Lcv_not_digit:
    cmpb    $97, %al                # 'a'
    jb      .Lcv_not_lower
    cmpb    $122, %al               # 'z'
    jbe     .Lcv_ok_char
.Lcv_not_lower:
    cmpb    $45, %al                # '-'
    je      .Lcv_hyphen
    cmpb    $33, %al                # '!'
    je      .Lcv_punct
    cmpb    $46, %al                # '.'
    je      .Lcv_punct
    cmpb    $44, %al                # ','
    je      .Lcv_punct
    jmp     .Lcv_invalid
.Lcv_ok_char:
    incl    %r13d
    jmp     .Lcv_char
.Lcv_hyphen:
    testl   %r15d, %r15d
    jnz     .Lcv_invalid
    incl    %r15d
    cmpl    %r9d, %r13d             # 不能在单词开头
    je      .Lcv_invalid
    movzbl  -1(%r12,%r13), %ecx
    cmpb    $97, %cl
    jb      .Lcv_invalid
    cmpb    $122, %cl
    ja      .Lcv_invalid
    movzbl  1(%r12,%r13), %ecx
    cmpb    $97, %cl
    jb      .Lcv_invalid
    cmpb    $122, %cl
    ja      .Lcv_invalid
    incl    %r13d
    jmp     .Lcv_char
.Lcv_punct:
    testl   %ebx, %ebx
    jnz     .Lcv_invalid
    incl    %ebx
    movzbl  1(%r12,%r13), %ecx
    testb   %cl, %cl                # 必须是最后一个字符
    jz      .Lcv_punct_ok
    cmpb    $32, %cl
    je      .Lcv_punct_ok
    jmp     .Lcv_invalid
.Lcv_punct_ok:
    incl    %r13d
    jmp     .Lcv_char
.Lcv_invalid:
    xorl    %r14d, %r14d
.Lcv_skip:
    movzbl  (%r12,%r13), %eax
    testb   %al, %al
    jz      .Lcv_token_end
    cmpb    $32, %al
    je      .Lcv_token_end
    incl    %r13d
    jmp     .Lcv_skip
.Lcv_token_end:
    testl   %r14d, %r14d
    jz      .Lcv_after
    incl    %r8d
.Lcv_after:
    cmpb    $0, (%r12,%r13)
    je      .Lcv_done
    incl    %r13d
    jmp     .Lcv_token
.Lcv_lead_space:
    incl    %r13d
    jmp     .Lcv_token
.Lcv_done:
    movl    %r8d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countValidWords, .-countValidWords

    .section .note.GNU-stack,"",@progbits