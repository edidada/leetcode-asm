# LeetCode 2530. Maximal Score After Applying K Operations
# long long maxKelements(int *nums, int numsSize, int k)
# 原地维护大顶堆：每次取堆顶加入得分，并把堆顶替换为 ceil(x / 3)，
# 然后重新下沉。重复 k 次。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

    .text
    .globl  maxKelements
    .type   maxKelements, @function
maxKelements:
    movl    %edx, %edx              # k 零扩展
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12              # 堆数组
    movl    %esi, %r13d             # 堆大小
    movl    %edx, %r14d             # 操作次数

    movl    %r13d, %ebx
    sarl    $1, %ebx
    decl    %ebx                    # i = n / 2 - 1
.Lmk_build:
    cmpl    $0, %ebx
    jl      .Lmk_built
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %ebx, %edx
    call    .Lmx_sift
    decl    %ebx
    jmp     .Lmk_build
.Lmk_built:
    xorl    %ebp, %ebp              # score = 0
.Lmk_op:
    testl   %r14d, %r14d
    jle     .Lmk_done
    movl    (%r12), %eax            # 当前最大值
    movl    %eax, %ecx              # 零扩展到 64 位
    addq    %rcx, %rbp              # score += max
    addl    $2, %eax
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx                    # eax = ceil(old / 3)
    movl    %eax, (%r12)
    movq    %r12, %rdi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lmx_sift
    decl    %r14d
    jmp     .Lmk_op
.Lmk_done:
    movq    %rbp, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxKelements, .-maxKelements

# mx_sift(int *heap, int n, int i) —— 大顶堆下沉
.Lmx_sift:
    movl    %esi, %esi              # n 零扩展
    movl    %edx, %edx              # i 零扩展
.Lmx_outer:
    movl    %edx, %eax
    addl    %eax, %eax
    incl    %eax                    # left = 2i + 1
    cmpl    %esi, %eax
    jge     .Lmx_done
    movl    %eax, %r8d              # largest = left
    leal    1(%rax), %r9d           # right
    cmpl    %esi, %r9d
    jge     .Lmx_cmp
    movl    (%rdi,%r9,4), %r10d
    movl    (%rdi,%rax,4), %r11d
    cmpl    %r11d, %r10d
    jle     .Lmx_cmp
    movl    %r9d, %r8d
.Lmx_cmp:
    movl    (%rdi,%rdx,4), %r10d
    movl    (%rdi,%r8,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lmx_done
    movl    %r11d, (%rdi,%rdx,4)
    movl    %r10d, (%rdi,%r8,4)
    movl    %r8d, %edx
    jmp     .Lmx_outer
.Lmx_done:
    ret

    .section .note.GNU-stack,"",@progbits