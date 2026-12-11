# LeetCode 3019. Number of Changing Keys
# int countKeyChanges(char *s)
# 比较相邻字符，忽略大小写差异，统计不同的次数。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  countKeyChanges
    .type   countKeyChanges, @function
countKeyChanges:
    xorl    %eax, %eax              # changes
    movzbl  (%rdi), %ecx            # previous char
    testb   %cl, %cl
    jz      .Lck_done
    # 转小写
    cmpb    $65, %cl                # 'A'
    jb      .Lck_start
    cmpb    $90, %cl                # 'Z'
    ja      .Lck_start
    addb    $32, %cl
.Lck_start:
    incq    %rdi

.Lck_loop:
    movzbl  (%rdi), %edx
    testb   %dl, %dl
    jz      .Lck_done
    # 转小写
    cmpb    $65, %dl
    jb      .Lck_compare
    cmpb    $90, %dl
    ja      .Lck_compare
    addb    $32, %dl
.Lck_compare:
    cmpb    %cl, %dl
    je      .Lck_same
    incl    %eax
.Lck_same:
    movl    %edx, %ecx
    incq    %rdi
    jmp     .Lck_loop

.Lck_done:
    ret
    .size   countKeyChanges, .-countKeyChanges

    .section .note.GNU-stack,"",@progbits