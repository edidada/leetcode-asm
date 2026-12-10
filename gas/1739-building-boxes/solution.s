# LeetCode 1739. Building Boxes
# int minimumBoxes(int n)
# 贪心按完整三角层放置：
#   第 i 个完整层需要 i*(i+1)/2 个盒子，同时使接触地面的盒子增加 i 个；
# 剩余盒子在下一层按 1, 2, 3... 个一组补齐，每组使地面接触数加 1。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  minimumBoxes
    .type   minimumBoxes, @function
minimumBoxes:
    movl    %edi, %edi              # 零扩展 n
    xorl    %r8d, %r8d              # 地面接触数
    xorl    %r9d, %r9d              # 已使用的盒子数
    movl    $1, %r10d               # 层号 i
.Lmb_layer:
    leaq    1(%r10), %rax
    imulq   %r10, %rax
    shrq    $1, %rax                # i*(i+1)/2
    leaq    (%r9,%rax), %rdx
    cmpq    %rdi, %rdx
    jg      .Lmb_partial
    movq    %rdx, %r9
    addq    %r10, %r8
    incl    %r10d
    jmp     .Lmb_layer

.Lmb_partial:
    subq    %r9, %rdi               # 剩余盒子数
    movl    $1, %r10d               # 每组大小 j
.Lmb_partial_loop:
    testq   %rdi, %rdi
    jle     .Lmb_done
    subq    %r10, %rdi
    incl    %r8d
    incl    %r10d
    jmp     .Lmb_partial_loop

.Lmb_done:
    movl    %r8d, %eax
    ret
    .size   minimumBoxes, .-minimumBoxes

    .section .note.GNU-stack,"",@progbits