# LeetCode 2593. Find Score of an Array After Marking All Elements
# long long findScore(int *nums, int numsSize)
# 把 (value, index) 打包成 64 位键并升序排序。依次取出未标记的最小元素，
# 累加其值，并标记它自己和左右相邻下标。键 = (value << 17) | index。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  findScore
    .type   findScore, @function
findScore:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    fs_arr(%rip), %r14

    xorl    %ecx, %ecx
.Lfs_build:
    cmpl    %r13d, %ecx
    jge     .Lfs_built
    movslq  (%r12,%rcx,4), %rax
    shlq    $17, %rax
    movl    %ecx, %edx
    addq    %rdx, %rax              # (value << 17) + index
    movq    %rax, (%r14,%rcx,8)
    incl    %ecx
    jmp     .Lfs_build
.Lfs_built:
    leaq    fs_mark(%rip), %r15
    xorl    %ecx, %ecx
.Lfs_zero_mark:
    cmpl    %r13d, %ecx
    jge     .Lfs_zero_done
    movb    $0, (%r15,%rcx)
    incl    %ecx
    jmp     .Lfs_zero_mark
.Lfs_zero_done:
    movq    %r14, %rdi
    movl    %r13d, %esi
    call    .Lhs64_sort

    xorl    %ebx, %ebx              # 得分
    xorl    %ebp, %ebp              # 排序后下标
.Lfs_scan:
    cmpl    %r13d, %ebp
    jge     .Lfs_done
    movq    (%r14,%rbp,8), %rax
    movl    %eax, %ecx
    andl    $131071, %ecx           # index
    cmpb    $0, (%r15,%rcx)
    jne     .Lfs_next
    movq    %rax, %rdx
    shrq    $17, %rdx               # value
    addq    %rdx, %rbx
    movb    $1, (%r15,%rcx)
    movl    %ecx, %edx
    decl    %edx
    cmpl    $0, %edx
    jl      .Lfs_skip_left
    movb    $1, (%r15,%rdx)
.Lfs_skip_left:
    movl    %ecx, %edx
    incl    %edx
    cmpl    %r13d, %edx
    jge     .Lfs_next
    movb    $1, (%r15,%rdx)
.Lfs_next:
    incl    %ebp
    jmp     .Lfs_scan
.Lfs_done:
    movq    %rbx, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findScore, .-findScore

# hs64_sift(long long *a, int n, int i) —— 大顶堆下沉
.Lhs64_sift:
    movl    %esi, %esi
    movl    %edx, %edx
.Lh64_outer:
    movl    %edx, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %esi, %eax
    jge     .Lh64_done
    movl    %eax, %r8d
    leal    1(%rax), %r9d
    cmpl    %esi, %r9d
    jge     .Lh64_cmp
    movq    (%rdi,%r9,8), %r10
    movq    (%rdi,%rax,8), %r11
    cmpq    %r11, %r10
    jle     .Lh64_cmp
    movl    %r9d, %r8d
.Lh64_cmp:
    movq    (%rdi,%rdx,8), %r10
    movq    (%rdi,%r8,8), %r11
    cmpq    %r10, %r11
    jle     .Lh64_done
    movq    %r11, (%rdi,%rdx,8)
    movq    %r10, (%rdi,%r8,8)
    movl    %r8d, %edx
    jmp     .Lh64_outer
.Lh64_done:
    ret

# hs64_sort(long long *a, int n) —— 原地堆排序（升序）
.Lhs64_sort:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %r13d, %ebx
    sarl    $1, %ebx
    decl    %ebx
.Lh64s_build:
    cmpl    $0, %ebx
    jl      .Lh64s_built
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %ebx, %edx
    call    .Lhs64_sift
    decl    %ebx
    jmp     .Lh64s_build
.Lh64s_built:
    movl    %r13d, %ebp
    decl    %ebp
.Lh64s_extract:
    cmpl    $0, %ebp
    jle     .Lh64s_done
    movq    (%r12), %rax
    movq    (%r12,%rbp,8), %rcx
    movq    %rcx, (%r12)
    movq    %rax, (%r12,%rbp,8)
    movq    %r12, %rdi
    movl    %ebp, %esi
    xorl    %edx, %edx
    call    .Lhs64_sift
    decl    %ebp
    jmp     .Lh64s_extract
.Lh64s_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
fs_arr:
    .zero   800040
fs_mark:
    .zero   100005

    .section .note.GNU-stack,"",@progbits