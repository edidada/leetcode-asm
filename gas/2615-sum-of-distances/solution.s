# LeetCode 2615. Sum of Distances
# long long *distance(int *nums, int numsSize, int *returnSize)
# 把下标按 (nums 值, 下标) 排序，同值下标连续成组；
# 组内用下标前缀和计算每个位置的左右距离之和。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize，返回值 rax

    .text
    .globl  distance
    .type   distance, @function
distance:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movl    %esi, (%rdx)            # *returnSize = n

    # key = (long long)nums[i] << 20 | i
    leaq    di_keys(%rip), %rbx
    xorl    %ecx, %ecx
.Ldi_build:
    cmpl    %r13d, %ecx
    jge     .Ldi_sort
    movslq  (%r12,%rcx,4), %rax
    shlq    $20, %rax
    addq    %rcx, %rax
    movq    %rax, (%rbx,%rcx,8)
    incl    %ecx
    jmp     .Ldi_build

.Ldi_sort:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    call    .Ldi_sort64

    leaq    di_pre(%rip), %rbp
    leaq    di_res(%rip), %r14
    xorl    %r15d, %r15d            # 组起点 s

.Ldi_group:
    cmpl    %r13d, %r15d
    jge     .Ldi_done

    movq    (%rbx,%r15,8), %rax
    sarq    $20, %rax
    movq    %rax, %r10              # 当前组的值

    # 找组终点 e
    movl    %r15d, %ecx
.Ldi_find_end:
    incl    %ecx
    cmpl    %r13d, %ecx
    jge     .Ldi_end_found
    movq    (%rbx,%rcx,8), %rax
    sarq    $20, %rax
    cmpq    %r10, %rax
    je      .Ldi_find_end

.Ldi_end_found:
    # 组内下标前缀和
    xorl    %eax, %eax
    movl    %r15d, %edx
.Ldi_prefix:
    cmpl    %ecx, %edx
    jge     .Ldi_prefix_done
    movq    (%rbx,%rdx,8), %rdi
    andq    $0xfffff, %rdi
    addq    %rdi, %rax
    movq    %rax, (%rbp,%rdx,8)
    incl    %edx
    jmp     .Ldi_prefix

.Ldi_prefix_done:
    movq    %rax, %r11              # 组内下标总和
    movl    %r15d, %edx
.Ldi_each:
    cmpl    %ecx, %edx
    jge     .Ldi_next_group

    movq    (%rbx,%rdx,8), %r8
    andq    $0xfffff, %r8           # 原始下标

    # 左侧：idx * leftCount - leftSum
    movl    %edx, %r9d
    subl    %r15d, %r9d
    xorl    %r10d, %r10d
    cmpl    %r15d, %edx
    je      .Ldi_no_left
    movq    -8(%rbp,%rdx,8), %r10
.Ldi_no_left:
    movq    %r8, %rax
    imulq   %r9, %rax
    subq    %r10, %rax

    # 右侧：rightSum - idx * rightCount
    movl    %ecx, %r9d
    decl    %r9d
    subl    %edx, %r9d
    movq    %r11, %r10
    subq    (%rbp,%rdx,8), %r10
    addq    %r10, %rax
    movq    %r8, %r10
    imulq   %r9, %r10
    subq    %r10, %rax

    movq    %rax, (%r14,%r8,8)
    incl    %edx
    jmp     .Ldi_each

.Ldi_next_group:
    movl    %ecx, %r15d
    jmp     .Ldi_group

.Ldi_done:
    movq    %r14, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   distance, .-distance

# void di_sort64(long long *a, int n) —— 升序堆排序
.Ldi_sort64:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %r12d, %ecx
    shrl    $1, %ecx
    decl    %ecx
.Ldi_build_heap:
    cmpl    $0, %ecx
    jl      .Ldi_build_done
    movl    %ecx, %r14d
    movq    %rbx, %rdi
    movl    %ecx, %esi
    movl    %r12d, %edx
    call    .Ldi_sift64
    movl    %r14d, %ecx
    decl    %ecx
    jmp     .Ldi_build_heap
.Ldi_build_done:
    movl    %r12d, %r13d
    decl    %r13d
.Ldi_extract:
    cmpl    $0, %r13d
    jle     .Ldi_sort_done
    movq    (%rbx), %rax
    movq    (%rbx,%r13,8), %rcx
    movq    %rcx, (%rbx)
    movq    %rax, (%rbx,%r13,8)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Ldi_sift64
    decl    %r13d
    jmp     .Ldi_extract
.Ldi_sort_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void di_sift64(long long *a, int start, int end)
.Ldi_sift64:
    movl    %esi, %eax
    movq    (%rdi,%rax,8), %r8
.Ldi_sift_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Ldi_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Ldi_no_right
    movq    (%rdi,%rcx,8), %r10
    movq    (%rdi,%r9,8), %r11
    cmpq    %r10, %r11
    jle     .Ldi_no_right
    movl    %r9d, %ecx
.Ldi_no_right:
    movq    (%rdi,%rcx,8), %r9
    cmpq    %r9, %r8
    jge     .Ldi_place
    movq    %r9, (%rdi,%rax,8)
    movl    %ecx, %eax
    jmp     .Ldi_sift_loop
.Ldi_place:
    movq    %r8, (%rdi,%rax,8)
    ret

    .bss
    .align  8
di_keys:
    .zero   800008
di_pre:
    .zero   800008
di_res:
    .zero   800008

    .section .note.GNU-stack,"",@progbits