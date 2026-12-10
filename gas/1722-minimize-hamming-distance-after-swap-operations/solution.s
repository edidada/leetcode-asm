# LeetCode 1722. Minimize Hamming Distance After Swap Operations
# int minimumHammingDistance(int *source, int sourceSize, int *target,
#                            int targetSize, int **allowedSwaps,
#                            int allowedSwapsSize, int *allowedSwapsColSize)
# 可交换的下标构成连通分量；同一分量内 source 的值可以任意重排。
# 对每个分量统计 source 与 target 的值，尽量配对，剩余即为不匹配数。
#
# System V AMD64 ABI:
#   rdi = source, esi = sourceSize, rdx = target, rcx = targetSize,
#   r8 = allowedSwaps, r9 = allowedSwapsSize, 8(%rsp) = allowedSwapsColSize

    .text
    .globl  minimumHammingDistance
    .type   minimumHammingDistance, @function
minimumHammingDistance:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # source
    movq    %rdx, %r13              # target
    movl    %esi, %r14d             # n
    movq    %r8, %r15               # allowedSwaps
    movl    %r9d, %ebx              # allowedSwapsSize

    leaq    hd_parent(%rip), %r8
    leaq    hd_head(%rip), %r9
    leaq    hd_next(%rip), %r10
    leaq    hd_rank(%rip), %rsi

    # 清零时间戳数组，避免上次调用的数据影响本次统计
    leaq    hd_stamp(%rip), %rdi
    xorl    %eax, %eax
    movl    $100005, %ecx
    cld
    rep stosl

    xorl    %ecx, %ecx
.Lhd_init:
    cmpl    %r14d, %ecx
    jge     .Lhd_unions
    movl    %ecx, (%r8,%rcx,4)
    movl    $-1, (%r9,%rcx,4)
    movl    $0, (%rsi,%rcx,4)
    incl    %ecx
    jmp     .Lhd_init

.Lhd_unions:
    xorl    %ecx, %ecx
.Lhd_union_loop:
    cmpl    %ebx, %ecx
    jge     .Lhd_group
    movq    (%r15,%rcx,8), %rdx
    movl    (%rdx), %edi
    call    .Ldsu_find
    movl    %eax, %r11d             # root a
    movq    (%r15,%rcx,8), %rdx
    movl    4(%rdx), %edi
    call    .Ldsu_find
    cmpl    %eax, %r11d
    je      .Lhd_union_next

    movl    (%rsi,%r11,4), %edx     # rank[a]
    cmpl    (%rsi,%rax,4), %edx
    jge     .Lhd_attach
    movl    %eax, (%r8,%r11,4)      # a 挂到 b
    jmp     .Lhd_union_next
.Lhd_attach:
    movl    %r11d, (%r8,%rax,4)     # b 挂到 a
    jne     .Lhd_union_next
    incl    (%rsi,%r11,4)
.Lhd_union_next:
    incl    %ecx
    jmp     .Lhd_union_loop

.Lhd_group:
    xorl    %ecx, %ecx
.Lhd_group_loop:
    cmpl    %r14d, %ecx
    jge     .Lhd_components
    movl    %ecx, %edi
    call    .Ldsu_find
    movl    (%r9,%rax,4), %edx      # head[root]
    movl    %edx, (%r10,%rcx,4)
    movl    %ecx, (%r9,%rax,4)
    incl    %ecx
    jmp     .Lhd_group_loop

.Lhd_components:
    xorl    %ebp, %ebp              # 答案
    leaq    hd_head(%rip), %r8
    leaq    hd_next(%rip), %r9
    leaq    hd_cnt(%rip), %r10
    leaq    hd_stamp(%rip), %r11
    xorl    %ecx, %ecx              # 分量根
.Lhd_comp_loop:
    cmpl    %r14d, %ecx
    jge     .Lhd_done
    movl    (%r8,%rcx,4), %eax
    cmpl    $-1, %eax
    je      .Lhd_next_comp

    leal    1(%rcx), %ebx           # 用 root+1 作为时间戳
    movl    %eax, %edi              # 链表头
    xorl    %esi, %esi              # 匹配数
    xorl    %r15d, %r15d            # 分量大小

.Lhd_src_loop:
    cmpl    $-1, %edi
    je      .Lhd_target_start
    incl    %r15d
    movl    (%r12,%rdi,4), %eax
    cmpl    %ebx, (%r11,%rax,4)
    je      .Lhd_src_seen
    movl    %ebx, (%r11,%rax,4)
    movl    $0, (%r10,%rax,4)
.Lhd_src_seen:
    incl    (%r10,%rax,4)
    movl    (%r9,%rdi,4), %edi
    jmp     .Lhd_src_loop

.Lhd_target_start:
    movl    (%r8,%rcx,4), %edi
.Lhd_target_loop:
    cmpl    $-1, %edi
    je      .Lhd_target_done
    movl    (%r13,%rdi,4), %eax
    cmpl    %ebx, (%r11,%rax,4)
    jne     .Lhd_target_next
    cmpl    $0, (%r10,%rax,4)
    jle     .Lhd_target_next
    decl    (%r10,%rax,4)
    incl    %esi
.Lhd_target_next:
    movl    (%r9,%rdi,4), %edi
    jmp     .Lhd_target_loop

.Lhd_target_done:
    subl    %esi, %r15d
    addl    %r15d, %ebp
.Lhd_next_comp:
    incl    %ecx
    jmp     .Lhd_comp_loop

.Lhd_done:
    movl    %ebp, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimumHammingDistance, .-minimumHammingDistance

# 并查集查找（路径减半），r8 = parent 基址，edi = 节点，返回 eax = 根
.Ldsu_find:
    movl    %edi, %eax
.Ldsu_loop:
    movl    (%r8,%rax,4), %edx
    cmpl    %eax, %edx
    je      .Ldsu_done
    movl    (%r8,%rdx,4), %edx      # 祖父节点
    movl    %edx, (%r8,%rax,4)
    movl    %edx, %eax
    jmp     .Ldsu_loop
.Ldsu_done:
    ret

    .bss
    .align  4
hd_parent:
    .zero   400020
hd_head:
    .zero   400020
hd_next:
    .zero   400020
hd_rank:
    .zero   400020
hd_cnt:
    .zero   400020
hd_stamp:
    .zero   400020

    .section .note.GNU-stack,"",@progbits