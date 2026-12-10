# LeetCode 2062. Count Vowel Substrings of a String
# int countVowelSubstrings(char *word)
# 枚举所有子串。固定左端点后向右扩展，遇到辅音立即停止；
# 用 5 位掩码记录五种元音，掩码等于 0x1F 时说明五个元音齐全。
#
# System V AMD64 ABI: rdi = word, 返回值 eax

    .text
    .globl  countVowelSubstrings
    .type   countVowelSubstrings, @function
countVowelSubstrings:
    xorl    %esi, %esi              # n = strlen(word)
.Lcv_len:
    cmpb    $0, (%rdi,%rsi)
    je      .Lcv_len_done
    incl    %esi
    jmp     .Lcv_len
.Lcv_len_done:
    xorl    %r8d, %r8d              # 答案
    xorl    %r9d, %r9d              # 左端点 i
.Lcv_outer:
    cmpl    %esi, %r9d
    jge     .Lcv_done
    xorl    %r10d, %r10d            # 元音掩码
    movl    %r9d, %r11d             # 右端点 j
.Lcv_inner:
    cmpl    %esi, %r11d
    jge     .Lcv_next_i
    movzbl  (%rdi,%r11), %eax
    cmpb    $97, %al                # 'a'
    je      .Lcv_v0
    cmpb    $101, %al               # 'e'
    je      .Lcv_v1
    cmpb    $105, %al               # 'i'
    je      .Lcv_v2
    cmpb    $111, %al               # 'o'
    je      .Lcv_v3
    cmpb    $117, %al               # 'u'
    je      .Lcv_v4
    jmp     .Lcv_next_i             # 辅音，当前左端点结束
.Lcv_v0:
    xorl    %edx, %edx
    jmp     .Lcv_set
.Lcv_v1:
    movl    $1, %edx
    jmp     .Lcv_set
.Lcv_v2:
    movl    $2, %edx
    jmp     .Lcv_set
.Lcv_v3:
    movl    $3, %edx
    jmp     .Lcv_set
.Lcv_v4:
    movl    $4, %edx
.Lcv_set:
    movl    %edx, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    orl     %eax, %r10d
    cmpl    $31, %r10d
    jne     .Lcv_no_count
    incl    %r8d
.Lcv_no_count:
    incl    %r11d
    jmp     .Lcv_inner
.Lcv_next_i:
    incl    %r9d
    jmp     .Lcv_outer
.Lcv_done:
    movl    %r8d, %eax
    ret
    .size   countVowelSubstrings, .-countVowelSubstrings

    .section .note.GNU-stack,"",@progbits