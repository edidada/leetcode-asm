# LeetCode 1966. Binary Searchable Numbers in an Unsorted Array
# int binarySearchableNumbers(int *nums, int numsSize)
# 若某元素左侧所有元素都不大于它、右侧所有元素都不小于它，则无论二分
# 如何取中点都会命中它。预处理后缀最小值，再顺序扫描并维护前缀最大值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  binarySearchableNumbers
    .type   binarySearchableNumbers, @function
binarySearchableNumbers:
    pushq   %rbx
    leaq    suf_min(%rip), %rbx

    # 后缀最小值
    movl    %esi, %r8d
    decl    %r8d
    movl    (%rdi,%r8,4), %eax
    movl    %eax, (%rbx,%r8,4)
    movl    %r8d, %ecx
    decl    %ecx
.Lbs_suf:
    testl   %ecx, %ecx
    js      .Lbs_scan
    movl    (%rdi,%rcx,4), %eax
    movl    4(%rbx,%rcx,4), %edx
    cmpl    %edx, %eax
    jle     .Lbs_suf_store
    movl    %edx, %eax
.Lbs_suf_store:
    movl    %eax, (%rbx,%rcx,4)
    decl    %ecx
    jmp     .Lbs_suf

.Lbs_scan:
    movl    $0x80000000, %r9d       # 前缀最大值 = INT_MIN
    xorl    %r10d, %r10d            # 计数
    xorl    %ecx, %ecx
.Lbs_loop:
    cmpl    %esi, %ecx
    jge     .Lbs_done
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r9d, %eax
    jl      .Lbs_next
    cmpl    (%rbx,%rcx,4), %eax
    jg      .Lbs_next
    incl    %r10d
.Lbs_next:
    cmpl    %r9d, %eax
    jle     .Lbs_next2
    movl    %eax, %r9d
.Lbs_next2:
    incl    %ecx
    jmp     .Lbs_loop

.Lbs_done:
    movl    %r10d, %eax
    popq    %rbx
    ret
    .size   binarySearchableNumbers, .-binarySearchableNumbers

    .bss
    .align  4
suf_min:
    .zero   400000

    .section .note.GNU-stack,"",@progbits