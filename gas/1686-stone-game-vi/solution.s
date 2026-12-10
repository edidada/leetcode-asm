# LeetCode 1686. Stone Game VI
# int stoneGameVI(int *aliceValues, int aliceValuesSize,
#                 int *bobValues, int bobValuesSize)
# 按 a[i]+b[i] 从大到小排序，Alice 取偶数位、Bob 取奇数位，
# 比较 Alice 的 a 之和与 Bob 的 b 之和。
#
# System V AMD64 ABI: rdi = aliceValues, rsi = aliceValuesSize,
#                     rdx = bobValues, ecx = bobValuesSize

    .text
    .globl  stoneGameVI
    .type   stoneGameVI, @function
stoneGameVI:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # aliceValues
    movq    %rdx, %r13              # bobValues
    movl    %esi, %r14d             # n
    leaq    sg_key(%rip), %rdi

    xorl    %ecx, %ecx
.Lsg_build:
    cmpl    %r14d, %ecx
    jge     .Lsg_heapify
    movl    (%r12,%rcx,4), %eax
    movl    (%r13,%rcx,4), %edx
    addl    %edx, %eax              # sum
    movl    %eax, %r8d
    shlq    $32, %r8
    movl    %ecx, %r9d
    orq     %r9, %r8                # key = (sum << 32) | index
    movq    %r8, (%rdi,%rcx,8)
    incl    %ecx
    jmp     .Lsg_build

.Lsg_heapify:
    movl    %r14d, %edx
    movl    %edx, %r15d
    sarl    $1, %r15d
    decl    %r15d
.Lsg_heap_loop:
    testl   %r15d, %r15d
    js      .Lsg_sort_start
    movl    %r15d, %esi
    call    .Lsg_sift
    decl    %r15d
    jmp     .Lsg_heap_loop

.Lsg_sort_start:
    movl    %r14d, %r15d
    decl    %r15d
.Lsg_sort_loop:
    testl   %r15d, %r15d
    jle     .Lsg_score
    movq    (%rdi), %rax
    movq    (%rdi,%r15,8), %rcx
    movq    %rcx, (%rdi)
    movq    %rax, (%rdi,%r15,8)
    xorl    %esi, %esi
    movl    %r15d, %edx
    call    .Lsg_sift
    decl    %r15d
    jmp     .Lsg_sort_loop

.Lsg_score:
    xorl    %r8d, %r8d              # Alice 得分
    xorl    %r9d, %r9d              # Bob 得分
    movl    %r14d, %ecx
    decl    %ecx
    xorl    %r10d, %r10d            # 0 = Alice, 1 = Bob
.Lsg_score_loop:
    testl   %ecx, %ecx
    js      .Lsg_compare
    movq    (%rdi,%rcx,8), %rax
    movl    %eax, %r11d             # 原始下标
    testl   %r10d, %r10d
    jnz     .Lsg_bob
    addl    (%r12,%r11,4), %r8d
    jmp     .Lsg_next
.Lsg_bob:
    addl    (%r13,%r11,4), %r9d
.Lsg_next:
    xorl    $1, %r10d
    decl    %ecx
    jmp     .Lsg_score_loop

.Lsg_compare:
    cmpl    %r9d, %r8d
    je      .Lsg_tie
    jl      .Lsg_bob_win
    movl    $1, %eax
    jmp     .Lsg_out
.Lsg_bob_win:
    movl    $-1, %eax
    jmp     .Lsg_out
.Lsg_tie:
    xorl    %eax, %eax
.Lsg_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   stoneGameVI, .-stoneGameVI

# rdi = 数组基址, esi = 起始下标, edx = 堆大小
.Lsg_sift:
.Lsg_sift_loop:
    leal    1(%rsi,%rsi), %eax      # 左孩子
    cmpl    %edx, %eax
    jge     .Lsg_sift_done
    leal    1(%rax), %ecx           # 右孩子
    cmpl    %edx, %ecx
    jge     .Lsg_sift_compare
    movq    (%rdi,%rax,8), %r8
    movq    (%rdi,%rcx,8), %r9
    cmpq    %r8, %r9
    jle     .Lsg_sift_compare
    movl    %ecx, %eax              # 选较大的孩子
.Lsg_sift_compare:
    movq    (%rdi,%rsi,8), %r8
    movq    (%rdi,%rax,8), %r9
    cmpq    %r9, %r8
    jge     .Lsg_sift_done
    movq    %r9, (%rdi,%rsi,8)
    movq    %r8, (%rdi,%rax,8)
    movl    %eax, %esi
    jmp     .Lsg_sift_loop
.Lsg_sift_done:
    ret

    .bss
    .align  8
sg_key:
    .zero   800000

    .section .note.GNU-stack,"",@progbits