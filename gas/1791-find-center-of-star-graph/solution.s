# LeetCode 1791. Find Center of Star Graph
# int findCenter(int **edges, int edgesSize, int *edgesColSize)
# 星形图的所有边都共享中心节点，因此前两条边的公共端点就是中心。
#
# System V AMD64 ABI: rdi = edges, esi = edgesSize, rdx = edgesColSize,
#                     返回值 eax

    .text
    .globl  findCenter
    .type   findCenter, @function
findCenter:
    movq    (%rdi), %rax            # 第一条边
    movl    (%rax), %r8d            # a
    movl    4(%rax), %r9d           # b

    movq    8(%rdi), %rax           # 第二条边
    movl    (%rax), %r10d           # c
    movl    4(%rax), %r11d          # d

    cmpl    %r10d, %r8d
    je      .Lfc_return_a
    cmpl    %r11d, %r8d
    je      .Lfc_return_a
    movl    %r9d, %eax
    ret

.Lfc_return_a:
    movl    %r8d, %eax
    ret
    .size   findCenter, .-findCenter

    .section .note.GNU-stack,"",@progbits