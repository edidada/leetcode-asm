# LeetCode 1422. Maximum Score After Splitting a String
# int maxScore(char *s)
# 统计整个字符串中 '1' 的总数；从左到右扫描分割点，
# 左边遇到 '0' 则左侧零的个数加一，遇到 '1' 则右侧一的个数减一，
# 每个分割点得分 = 左侧零个数 + 右侧一个数，取最大值。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  maxScore
    .type   maxScore, @function
maxScore:
    xorl    %ecx, %ecx              # length
.Lms_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lms_len_done
    incl    %ecx
    jmp     .Lms_len
.Lms_len_done:
    xorl    %r8d, %r8d              # total ones
    xorl    %edx, %edx
.Lms_count:
    cmpl    %ecx, %edx
    jge     .Lms_split_init
    cmpb    $49, (%rdi,%rdx)        # '1'
    jne     .Lms_c_next
    incl    %r8d
.Lms_c_next:
    incl    %edx
    jmp     .Lms_count

.Lms_split_init:
    xorl    %r9d, %r9d              # zeros on the left
    xorl    %eax, %eax              # best score
    xorl    %edx, %edx              # split index
.Lms_split:
    leal    -1(%rcx), %r10d
    cmpl    %r10d, %edx
    jge     .Lms_done
    cmpb    $48, (%rdi,%rdx)        # '0'
    jne     .Lms_is_one
    incl    %r9d
    jmp     .Lms_score
.Lms_is_one:
    decl    %r8d
.Lms_score:
    movl    %r9d, %r10d
    addl    %r8d, %r10d
    cmpl    %eax, %r10d
    jle     .Lms_s_next
    movl    %r10d, %eax
.Lms_s_next:
    incl    %edx
    jmp     .Lms_split

.Lms_done:
    ret
    .size   maxScore, .-maxScore

    .section .note.GNU-stack,"",@progbits