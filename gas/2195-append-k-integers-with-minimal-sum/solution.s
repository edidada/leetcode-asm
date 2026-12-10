# LeetCode 2195. Append K Integers With Minimal Sum
# long long minimalKSum(int *nums, int numsSize, int k)
# 把数组复制一份排序，顺序扫描：每遇到一个已有的数，就在它之前把缺失的
# 正整数尽量补够；补满 k 个即结束，否则跳过这个数继续。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

    .text
    .globl  minimalKSum
    .type   minimalKSum, @function
minimalKSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    leaq    mks_copy(%rip), %rbx
    movl    %esi, %r12d             # n
    movl    %edx, %ebp              # remaining = k

    # 复制输入，避免修改调用者的数组
    xorl    %ecx, %ecx
.Lmk_copy:
    cmpl    %r12d, %ecx
    jge     .Lmk_copied
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lmk_copy

.Lmk_copied:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lhsort

    movq    $1, %r14                # cur = 1
    xorl    %r15d, %r15d            # sum = 0
    xorl    %r13d, %r13d            # i = 0

.Lmk_walk:
    testl   %ebp, %ebp
    jz      .Lmk_finish
    cmpl    %r12d, %r13d
    jge     .Lmk_tail

    movslq  (%rbx,%r13,4), %rax
    incl    %r13d
    cmpq    %r14, %rax
    jl      .Lmk_walk               # 小于 cur：已被覆盖

    movq    %rax, %rcx
    subq    %r14, %rcx              # gap = v - cur
    movslq  %ebp, %rdx
    cmpq    %rdx, %rcx
    jle     .Lmk_take_ready
    movq    %rdx, %rcx              # take = min(gap, remaining)

.Lmk_take_ready:
    leaq    (%r14,%r14), %rdx
    addq    %rcx, %rdx
    decq    %rdx
    imulq   %rcx, %rdx
    shrq    $1, %rdx                # take*(2*cur+take-1)/2
    addq    %rdx, %r15
    addq    %rcx, %r14
    subl    %ecx, %ebp
    testl   %ebp, %ebp
    jz      .Lmk_finish
    cmpq    %rax, %r14
    jne     .Lmk_walk
    incq    %r14                    # 跳过这个已存在的数
    jmp     .Lmk_walk

.Lmk_tail:
    movslq  %ebp, %rcx
    leaq    (%r14,%r14), %rdx
    addq    %rcx, %rdx
    decq    %rdx
    imulq   %rcx, %rdx
    shrq    $1, %rdx
    addq    %rdx, %r15

.Lmk_finish:
    movq    %r15, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimalKSum, .-minimalKSum

# void hsort(int *a, int n)：原地堆排序（升序）
.Lhsort:
    cmpl    $2, %esi
    jl      .Lh_ret

    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lh_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift
    decl    %r13d
    jns     .Lh_build

    movl    %r12d, %r13d
    decl    %r13d
.Lh_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift
    decl    %r13d
    jnz     .Lh_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lh_ret:
    ret

# void sift(int *a, int start, int end)：大顶堆下沉，end 为开区间
.Lsift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Ls_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Ls_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Ls_no_right
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %r10d, (%rdi,%r9,4)
    jle     .Ls_no_right
    movl    %r9d, %ecx
.Ls_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Ls_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Ls_loop
.Ls_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
mks_copy:
    .zero   400000

    .section .note.GNU-stack,"",@progbits