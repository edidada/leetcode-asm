# LeetCode 2171. Removing Minimum Number of Magic Beans
# long long minimumRemoval(int *beans, int beansSize)
# 排序后枚举最终保留的值 x 等于 beans[i]。保留 n-i 颗豆子时剩余总和为
# (n-i)*x，需要移除 total - (n-i)*x，故答案为 total - max((n-i)*beans[i])。
#
# System V AMD64 ABI: rdi = beans, esi = beansSize, 返回值 rax

    .text
    .globl  minimumRemoval
    .type   minimumRemoval, @function
minimumRemoval:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12              # beans
    movl    %esi, %r13d             # n

    xorl    %ebx, %ebx              # 总和
    xorl    %ecx, %ecx
.Lmr_sum:
    cmpl    %r13d, %ecx
    jge     .Lmr_sort
    movl    (%r12,%rcx,4), %eax
    addq    %rax, %rbx
    incl    %ecx
    jmp     .Lmr_sum

.Lmr_sort:
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lheap_sort

    xorl    %r8d, %r8d              # 保留豆子的最大值
    xorl    %ecx, %ecx
.Lmr_scan:
    cmpl    %r13d, %ecx
    jge     .Lmr_answer
    movl    (%r12,%rcx,4), %eax
    movq    %r13, %rdx
    subq    %rcx, %rdx
    imulq   %rax, %rdx
    cmpq    %rdx, %r8
    cmovl   %rdx, %r8
    incl    %ecx
    jmp     .Lmr_scan

.Lmr_answer:
    movq    %rbx, %rax
    subq    %r8, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minimumRemoval, .-minimumRemoval

# 原地堆排序：rdi = 数组, esi = 长度
.Lheap_sort:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp

    movl    %esi, %r12d             # n
    movl    %esi, %ebx
    sarl    $1, %ebx
    decl    %ebx                    # 最后一个非叶节点

.Lhs_build:
    testl   %ebx, %ebx
    js      .Lhs_ready
    movl    %ebx, %r8d
    movl    %r12d, %r9d
    call    .Lsift_down
    decl    %ebx
    jmp     .Lhs_build

.Lhs_ready:
    movl    %r12d, %ebx
    decl    %ebx                    # end
.Lhs_extract:
    testl   %ebx, %ebx
    jle     .Lhs_done
    movl    (%rdi), %eax
    movl    (%rdi,%rbx,4), %ecx
    movl    %ecx, (%rdi)
    movl    %eax, (%rdi,%rbx,4)
    xorl    %r8d, %r8d
    movl    %ebx, %r9d
    call    .Lsift_down
    decl    %ebx
    jmp     .Lhs_extract
.Lhs_done:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret

# 下滤：rdi = 数组, r8d = 根下标, r9d = 堆大小
.Lsift_down:
.Lsd_loop:
    leal    1(%r8,%r8), %eax        # left child
    cmpl    %r9d, %eax
    jge     .Lsd_done
    leal    1(%rax), %edx           # right child
    movl    %eax, %r10d
    cmpl    %r9d, %edx
    jge     .Lsd_have_child
    movl    (%rdi,%rdx,4), %r11d
    movl    (%rdi,%rax,4), %ecx
    cmpl    %ecx, %r11d
    jle     .Lsd_have_child
    movl    %edx, %r10d
.Lsd_have_child:
    movl    (%rdi,%r8,4), %ecx
    movl    (%rdi,%r10,4), %r11d
    cmpl    %r11d, %ecx
    jge     .Lsd_done
    movl    %r11d, (%rdi,%r8,4)
    movl    %ecx, (%rdi,%r10,4)
    movl    %r10d, %r8d
    jmp     .Lsd_loop
.Lsd_done:
    ret

    .section .note.GNU-stack,"",@progbits