# LeetCode 2607. Make K-Subarray Sums Equal
# long long makeSubKSumEqual(int *arr, int arrSize, int k)
# 下标相差 k 的元素属于同一组（互达），每组最终必须相等。
# 组数 g = gcd(n, k)，每组取中位数时绝对差之和最小。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k，返回值 rax

    .text
    .globl  makeSubKSumEqual
    .type   makeSubKSumEqual, @function
makeSubKSumEqual:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # arr
    movl    %esi, %r13d             # n
    movl    %edx, %ecx              # k

    # g = gcd(n, k)
    movl    %r13d, %eax
.Lmk_gcd:
    testl   %ecx, %ecx
    jz      .Lmk_gcd_done
    xorl    %edx, %edx
    divl    %ecx
    movl    %ecx, %eax
    movl    %edx, %ecx
    jmp     .Lmk_gcd
.Lmk_gcd_done:
    movl    %eax, %r14d             # g

    leaq    mk_tmp(%rip), %rbx
    xorl    %ebp, %ebp              # 总代价（64 位）
    xorl    %r15d, %r15d            # 组编号 r

.Lmk_group:
    cmpl    %r14d, %r15d
    jge     .Lmk_done

    # 收集 arr[r], arr[r+g], ...
    xorl    %r10d, %r10d            # j
    movl    %r15d, %r11d            # 下标
.Lmk_copy:
    cmpl    %r13d, %r11d
    jge     .Lmk_sort
    movl    (%r12,%r11,4), %eax
    movl    %eax, (%rbx,%r10,4)
    incl    %r10d
    addl    %r14d, %r11d
    jmp     .Lmk_copy

.Lmk_sort:
    movq    %rbx, %rdi
    movl    %r10d, %esi
    call    .Lmk_heap_sort

    # 重新计算组大小 m = (n - 1 - r) / g + 1
    movl    %r13d, %eax
    decl    %eax
    subl    %r15d, %eax
    xorl    %edx, %edx
    divl    %r14d
    incl    %eax
    movl    %eax, %r11d             # m

    movl    %r11d, %eax
    shrl    $1, %eax
    movl    (%rbx,%rax,4), %r8d     # 中位数

    xorl    %ecx, %ecx
.Lmk_sum:
    cmpl    %r11d, %ecx
    jge     .Lmk_next_group
    movl    (%rbx,%rcx,4), %eax
    subl    %r8d, %eax
    movslq  %eax, %rax
    testq   %rax, %rax
    jns     .Lmk_abs_ok
    negq    %rax
.Lmk_abs_ok:
    addq    %rax, %rbp
    incl    %ecx
    jmp     .Lmk_sum

.Lmk_next_group:
    incl    %r15d
    jmp     .Lmk_group

.Lmk_done:
    movq    %rbp, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   makeSubKSumEqual, .-makeSubKSumEqual

# void mk_heap_sort(int *a, int n) —— 升序堆排序
.Lmk_heap_sort:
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
.Lmk_build:
    cmpl    $0, %ecx
    jl      .Lmk_build_done
    movl    %ecx, %r14d
    movq    %rbx, %rdi
    movl    %ecx, %esi
    movl    %r12d, %edx
    call    .Lmk_sift
    movl    %r14d, %ecx
    decl    %ecx
    jmp     .Lmk_build
.Lmk_build_done:
    movl    %r12d, %r13d
    decl    %r13d
.Lmk_extract:
    cmpl    $0, %r13d
    jle     .Lmk_sort_done
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lmk_sift
    decl    %r13d
    jmp     .Lmk_extract
.Lmk_sort_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void mk_sift(int *a, int start, int end)，end 为开区间
.Lmk_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lmk_sift_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lmk_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lmk_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lmk_no_right
    movl    %r9d, %ecx
.Lmk_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lmk_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lmk_sift_loop
.Lmk_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  8
mk_tmp:
    .zero   400004

    .section .note.GNU-stack,"",@progbits