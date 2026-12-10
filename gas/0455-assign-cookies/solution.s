# LeetCode 455. Assign Cookies
# int findContentChildren(int *g, int gSize, int *s, int sSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = g, esi = gSize, rdx = s, ecx = sSize
# 两个数组升序排序后用双指针贪心匹配

    .text
    .globl  findContentChildren
    .type   findContentChildren, @function
findContentChildren:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # g
    movl    %esi, %r12d             # gSize
    movq    %rdx, %r13              # s
    movl    %ecx, %r14d             # sSize
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsort_int
    movq    %r13, %rdi
    movl    %r14d, %esi
    call    .Lsort_int
    xorl    %r8d, %r8d              # 孩子下标
    xorl    %r9d, %r9d              # 饼干下标
    xorl    %eax, %eax              # 满足人数
.Lfc_loop:
    cmpl    %r12d, %r8d
    jge     .Lfc_done
    cmpl    %r14d, %r9d
    jge     .Lfc_done
    movl    (%rbx,%r8,4), %ecx
    movl    (%r13,%r9,4), %edx
    cmpl    %ecx, %edx
    jl      .Lfc_next_j             # 饼干不够大
    incl    %eax
    incl    %r8d
    incl    %r9d
    jmp     .Lfc_loop
.Lfc_next_j:
    incl    %r9d
    jmp     .Lfc_loop
.Lfc_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findContentChildren, .-findContentChildren

# 插入排序：%rdi = 数组，%esi = 长度
.Lsort_int:
    movl    $1, %ecx
.Lsi2_outer:
    cmpl    %esi, %ecx
    jge     .Lsi2_done
    movl    (%rdi,%rcx,4), %eax     # 待插入值
    movl    %ecx, %edx
    decl    %edx
.Lsi2_inner:
    cmpl    $0, %edx
    jl      .Lsi2_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi2_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi2_inner
.Lsi2_place:
    movl    %edx, %r9d
    incl    %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi2_outer
.Lsi2_done:
    ret

    .section .note.GNU-stack,"",@progbits