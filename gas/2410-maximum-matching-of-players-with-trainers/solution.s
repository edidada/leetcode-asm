# LeetCode 2410. Maximum Matching of Players With Trainers
# int matchPlayersAndTrainers(int *players, int playersSize,
#                             int *trainers, int trainersSize)
# 两队分别排序，然后双指针从小到大贪心匹配。
#
# System V AMD64 ABI: rdi = players, esi = playersSize, rdx = trainers,
#                     ecx = trainersSize, 返回值 eax

    .text
# rdi = a, esi = root, edx = heapSize，将 a[root] 下沉
.Lmp_sift:
    leal    1(%rsi,%rsi), %eax      # child
    movl    (%rdi,%rsi,4), %r8d
.Lmp_sloop:
    cmpl    %edx, %eax
    jge     .Lmp_done
    leal    1(%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lmp_have_child
    movl    (%rdi,%rax,4), %r9d
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %r9d, %r10d
    jle     .Lmp_have_child
    movl    %ecx, %eax              # 选择较大的孩子
.Lmp_have_child:
    movl    (%rdi,%rax,4), %r9d
    cmpl    %r8d, %r9d
    jle     .Lmp_done
    movl    %r9d, (%rdi,%rsi,4)
    movl    %eax, %esi
    leal    1(%rax,%rax), %eax
    jmp     .Lmp_sloop
.Lmp_done:
    movl    %r8d, (%rdi,%rsi,4)
    ret

# rdi = a, esi = n，原地升序排序（堆排序）
.Lmp_sort:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %ebp

    # 建大顶堆
    movl    %ebp, %r12d
    sarl    $1, %r12d
    decl    %r12d
.Lmp_build:
    cmpl    $0, %r12d
    jl      .Lmp_sort_setup
    movq    %rbx, %rdi
    movl    %r12d, %esi
    movl    %ebp, %edx
    call    .Lmp_sift
    decl    %r12d
    jmp     .Lmp_build

.Lmp_sort_setup:
    movl    %ebp, %r13d
    decl    %r13d
.Lmp_extract:
    cmpl    $0, %r13d
    jle     .Lmp_exit
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lmp_sift
    decl    %r13d
    jmp     .Lmp_extract

.Lmp_exit:
    addq    $8, %rsp
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .globl  matchPlayersAndTrainers
    .type   matchPlayersAndTrainers, @function
matchPlayersAndTrainers:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %ebp
    movq    %rdx, %r12
    movl    %ecx, %r13d

    movq    %rbx, %rdi
    movl    %ebp, %esi
    call    .Lmp_sort
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lmp_sort

    xorl    %eax, %eax              # 匹配数
    xorl    %ecx, %ecx              # 玩家指针
    xorl    %edx, %edx              # 教练指针
.Lmpt_loop:
    cmpl    %ebp, %ecx
    jge     .Lmpt_done
    cmpl    %r13d, %edx
    jge     .Lmpt_done
    movl    (%rbx,%rcx,4), %r8d
    movl    (%r12,%rdx,4), %r9d
    cmpl    %r8d, %r9d
    jl      .Lmpt_advance_trainer
    incl    %eax
    incl    %ecx
    incl    %edx
    jmp     .Lmpt_loop
.Lmpt_advance_trainer:
    incl    %edx
    jmp     .Lmpt_loop

.Lmpt_done:
    addq    $8, %rsp
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   matchPlayersAndTrainers, .-matchPlayersAndTrainers

    .section .note.GNU-stack,"",@progbits