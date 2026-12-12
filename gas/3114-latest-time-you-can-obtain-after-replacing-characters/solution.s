# LeetCode 3114. Latest Time You Can Obtain After Replacing Characters
# char *findLatestTime(char *s)
# 原地贪心替换：先确定小时十位，再确定小时个位，最后替换分钟。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  findLatestTime
    .type   findLatestTime, @function
findLatestTime:
    cmpb    $63, (%rdi)             # '?'
    jne     .Lflt_hour_tens_done
    movzbl  1(%rdi), %eax
    cmpb    $63, %al
    je      .Lflt_set_two
    cmpb    $51, %al                # '3'
    jle     .Lflt_set_two
    movb    $49, (%rdi)             # '1'
    jmp     .Lflt_hour_tens_done
.Lflt_set_two:
    movb    $50, (%rdi)             # '2'

.Lflt_hour_tens_done:
    cmpb    $63, 1(%rdi)
    jne     .Lflt_hour_ones_done
    cmpb    $50, (%rdi)             # '2'
    jne     .Lflt_set_nine
    movb    $51, 1(%rdi)            # '3'
    jmp     .Lflt_hour_ones_done
.Lflt_set_nine:
    movb    $57, 1(%rdi)            # '9'

.Lflt_hour_ones_done:
    cmpb    $63, 3(%rdi)
    jne     .Lflt_minute_tens_done
    movb    $53, 3(%rdi)            # '5'
.Lflt_minute_tens_done:
    cmpb    $63, 4(%rdi)
    jne     .Lflt_done
    movb    $57, 4(%rdi)            # '9'
.Lflt_done:
    movq    %rdi, %rax
    ret
    .size   findLatestTime, .-findLatestTime

    .section .note.GNU-stack,"",@progbits