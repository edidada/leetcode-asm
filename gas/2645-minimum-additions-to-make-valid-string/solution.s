# LeetCode 2645. Minimum Additions to Make Valid String
# int addMinimum(char *word)
# 把 word 看作 "abc" 无限循环的子序列：
#   - 第一个字符前补 word[0]-'a' 个字符；
#   - 相邻字符若跨过 d 个位置，补 (d+2)%3 个；
#   - 最后补 'c'-word[last] 个字符。
#
# System V AMD64 ABI: rdi = word，返回值 eax

    .text
    .globl  addMinimum
    .type   addMinimum, @function
addMinimum:
    xorl    %eax, %eax
    movzbl  (%rdi), %ecx
    testb   %cl, %cl
    jz      .Lam_done

    subl    $97, %ecx               # 'a'
    addl    %ecx, %eax              # 首字符之前
    movl    %ecx, %edx              # prev

.Lam_next:
    incq    %rdi
    movzbl  (%rdi), %ecx
    testb   %cl, %cl
    jz      .Lam_tail
    subl    $97, %ecx               # cur

    movl    %ecx, %r8d
    subl    %edx, %r8d              # cur - prev
    addl    $2, %r8d
    cmpl    $3, %r8d
    jl      .Lam_mod_done
    subl    $3, %r8d
.Lam_mod_done:
    addl    %r8d, %eax
    movl    %ecx, %edx
    jmp     .Lam_next

.Lam_tail:
    subl    %edx, %eax
    addl    $2, %eax                # 'c' - prev
.Lam_done:
    ret
    .size   addMinimum, .-addMinimum

    .section .note.GNU-stack,"",@progbits