# LeetCode 2274. Maximum Consecutive Floors Without Special Floors
# int maxConsecutive(int bottom, int top, int *special, int specialSize)
# 把 special 排序后，答案来自三段区间的最大值：
#   special[0] - bottom
#   special[i] - special[i-1] - 1
#   top - special[最后一项]
# 使用堆排序，并把输入复制到静态缓冲区，避免修改调用者的数组。
#
# System V AMD64 ABI: edi = bottom, esi = top, rdx = special,
#                     ecx = specialSize, 返回值 eax

    .text
    .globl  maxConsecutive
    .type   maxConsecutive, @function
maxConsecutive:
    testl   %ecx, %ecx
    jle     .Lmcf_no_special

    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d             # bottom
    movl    %esi, %r13d             # top
    movq    %rdx, %r14              # special
    movl    %ecx, %r15d             # specialSize
    leaq    floor_buf(%rip), %rbx

    xorl    %ecx, %ecx
.Lmcf_copy:
    cmpl    %r15d, %ecx
    jge     .Lmcf_sort
    movl    (%r14,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lmcf_copy

.Lmcf_sort:
    movq    %rbx, %rdi
    movl    %r15d, %esi
    call    .Lfloor_sort

    movl    (%rbx), %eax
    subl    %r12d, %eax             # best = special[0] - bottom
    movl    $1, %ecx
.Lmcf_scan:
    cmpl    %r15d, %ecx
    jge     .Lmcf_tail
    movl    (%rbx,%rcx,4), %edx
    subl    -4(%rbx,%rcx,4), %edx
    decl    %edx
    cmpl    %eax, %edx
    jle     .Lmcf_scan_next
    movl    %edx, %eax
.Lmcf_scan_next:
    incl    %ecx
    jmp     .Lmcf_scan

.Lmcf_tail:
    movl    %r13d, %edx
    subl    -4(%rbx,%r15,4), %edx
    cmpl    %eax, %edx
    jle     .Lmcf_finish
    movl    %edx, %eax

.Lmcf_finish:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

.Lmcf_no_special:
    movl    %esi, %eax
    subl    %edi, %eax
    incl    %eax
    ret
    .size   maxConsecutive, .-maxConsecutive

# floor_sort(int *a, int n) —— 原地堆排序（升序）
.Lfloor_sort:
    cmpl    $2, %esi
    jl      .Lfs_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lfs_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lfloor_sift
    decl    %r13d
    jns     .Lfs_build

    movl    %r12d, %r13d
    decl    %r13d
.Lfs_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lfloor_sift
    decl    %r13d
    jnz     .Lfs_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lfs_ret:
    ret

# floor_sift(int *a, int start, int end)，end 为开区间
.Lfloor_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lfsi_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lfsi_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lfsi_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lfsi_no_right
    movl    %r9d, %ecx
.Lfsi_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lfsi_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lfsi_loop
.Lfsi_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
floor_buf:
    .zero   400000

    .section .note.GNU-stack,"",@progbits