# LeetCode 2952. Minimum Number of Coins to be Added
# int minimumAddedCoins(int *coins, int coinsSize, int target)
# 排序后维护前缀可覆盖区间 [1, coverage]：
# 若下一枚硬币 <= coverage + 1 就扩展 coverage，否则必须补一枚 coverage + 1。
#
# System V AMD64 ABI: rdi = coins, esi = coinsSize, edx = target

    .text
    .globl  minimumAddedCoins
    .type   minimumAddedCoins, @function
minimumAddedCoins:
    movl    %edx, %r11d             # 保存 target
    subq    $8, %rsp
    call    .Lsort_i32
    addq    $8, %rsp

    xorl    %eax, %eax              # added = 0
    xorl    %ecx, %ecx              # coverage = 0
    xorl    %edx, %edx              # i = 0

.Lmac_loop:
    cmpl    %r11d, %ecx
    jge     .Lmac_done
    cmpl    %esi, %edx
    jge     .Lmac_add_coin
    movl    (%rdi,%rdx,4), %r9d
    leal    1(%rcx), %r10d
    cmpl    %r10d, %r9d
    jg      .Lmac_add_coin
    addl    %r9d, %ecx
    incl    %edx
    jmp     .Lmac_loop

.Lmac_add_coin:
    addl    %ecx, %ecx
    incl    %ecx                    # coverage = coverage * 2 + 1
    incl    %eax
    jmp     .Lmac_loop

.Lmac_done:
    ret
    .size   minimumAddedCoins, .-minimumAddedCoins

# 插入排序：rdi = 数组, esi = 长度，按升序原地排序
.Lsort_i32:
    movl    $1, %ecx
.Lsi_outer:
    cmpl    %esi, %ecx
    jge     .Lsi_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lsi_inner:
    cmpl    $0, %edx
    jl      .Lsi_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi_inner
.Lsi_place:
    leal    1(%rdx), %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi_outer
.Lsi_done:
    ret

    .section .note.GNU-stack,"",@progbits