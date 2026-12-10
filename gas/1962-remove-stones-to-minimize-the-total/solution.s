# LeetCode 1962. Remove Stones to Minimize the Total
# int minStoneSum(int *piles, int pilesSize, int k)
# 每次应操作当前最大的石堆。用大顶堆模拟：取出堆顶，移除 floor(x/2)
# 后放回，重复 k 次，剩余总和即答案。
#
# System V AMD64 ABI: rdi = piles, esi = pilesSize, edx = k, 返回值 eax

    .text
    .globl  minStoneSum
    .type   minStoneSum, @function
minStoneSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    leaq    stone_heap(%rip), %rbx
    movl    %esi, %r12d             # n
    movl    %edx, %r13d             # k
    xorl    %r14d, %r14d            # 总和

    xorl    %ecx, %ecx
.Lms_copy:
    cmpl    %r12d, %ecx
    jge     .Lms_build_setup
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r14
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lms_copy

.Lms_build_setup:
    movl    %r12d, %r15d
    shrl    $1, %r15d
    decl    %r15d
.Lms_build:
    cmpl    $0, %r15d
    jl      .Lms_ops
    movq    %rbx, %rdi
    movl    %r15d, %esi
    movl    %r12d, %edx
    call    .Lsift_down
    decl    %r15d
    jmp     .Lms_build

.Lms_ops:
    testl   %r13d, %r13d
    jle     .Lms_done
    movl    (%rbx), %eax            # 最大值
    movl    %eax, %ecx
    shrl    $1, %ecx                # 移除 floor(x/2)
    subl    %ecx, %eax
    subl    %ecx, %r14d
    movl    %eax, (%rbx)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r12d, %edx
    call    .Lsift_down
    decl    %r13d
    jmp     .Lms_ops

.Lms_done:
    movl    %r14d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minStoneSum, .-minStoneSum

# void sift_down(int *a, int start, int end)
# 大顶堆，end 为开区间；rdi = a, esi = start, edx = end
.Lsift_down:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lsd_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lsd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lsd_no_right
    movl    %r9d, %ecx
.Lsd_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lsd_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
stone_heap:
    .zero   80000

    .section .note.GNU-stack,"",@progbits