# LeetCode 2712. Minimum Cost to Make All Characters Equal
# long long minimumCost(char *s)
# 相邻字符不同时，可以选择翻转左侧或右侧；代价取 min(i, n-i)。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  minimumCost
    .type   minimumCost, @function
minimumCost:
    xorl    %ecx, %ecx
.Lmc_find_end:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmc_have_len
    incl    %ecx
    jmp     .Lmc_find_end
.Lmc_have_len:
    xorl    %eax, %eax              # total cost
    movl    $1, %edx                # i
.Lmc_loop:
    cmpl    %ecx, %edx
    jge     .Lmc_done
    movzbl  (%rdi,%rdx), %r8d
    cmpb    -1(%rdi,%rdx), %r8b
    je      .Lmc_next
    movl    %edx, %r9d              # min(i, n-i)
    movl    %ecx, %r10d
    subl    %edx, %r10d
    cmpl    %r9d, %r10d
    cmovll  %r10d, %r9d
    addq    %r9, %rax
.Lmc_next:
    incl    %edx
    jmp     .Lmc_loop
.Lmc_done:
    ret
    .size   minimumCost, .-minimumCost

    .section .note.GNU-stack,"",@progbits