# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3371. Identify the Largest Outlier in an Array
    # int getLargestOutlier(int *nums, int numsSize)
    # 数组总和为 total。若候选元素 x 是 outlier，则剩余元素之和为 total-x，
    # 它必须等于 2*y，其中 y 是“和元素”。因此 total-x 必须为偶数，且
    # 剩余的 y 必须存在。排序后二分统计 y 的个数即可。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .bss
    .balign 4
lo_arr:
    .zero 100000 * 4
    .text
    .globl getLargestOutlier
getLargestOutlier:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    # total
    xorl %r14d, %r14d
    xorl %ecx, %ecx
.LgetLargestOutliersum:
    cmpl %r13d, %ecx
    jge .LgetLargestOutliersum_done
    movslq (%r12,%rcx,4), %rax
    addq %rax, %r14
    incl %ecx
    jmp .LgetLargestOutliersum
.LgetLargestOutliersum_done:
    leaq lo_arr(%rip), %rbx
    movq %rbx, %rdi
    xorl %eax, %eax
    movl $100000, %ecx
    rep stosl
    movq %r12, %rsi
    movq %rbx, %rdi
    movl %r13d, %ecx
    rep movsl
    # 堆排序（升序）
    cmpl $2, %r13d
    jl .LgetLargestOutliersorted
    movl %r13d, %ebp
    shrl $1, %ebp
    decl %ebp
.LgetLargestOutlierbuild:
    movq %rbx, %rdi
    movl %ebp, %esi
    movl %r13d, %edx
    call sift_int
    decl %ebp
    jns .LgetLargestOutlierbuild
    movl %r13d, %ebp
    decl %ebp
.LgetLargestOutlierextract:
    movl (%rbx), %eax
    movl (%rbx,%rbp,4), %ecx
    movl %ecx, (%rbx)
    movl %eax, (%rbx,%rbp,4)
    movq %rbx, %rdi
    xorl %esi, %esi
    movl %ebp, %edx
    call sift_int
    decl %ebp
    jnz .LgetLargestOutlierextract
.LgetLargestOutliersorted:
    movq $-1000000000000000000, %r15  # answer
    xorl %ebp, %ebp  # i
.LgetLargestOutlierloop:
    cmpl %r13d, %ebp
    jge .LgetLargestOutlierdone
    movslq (%rbx,%rbp,4), %rdx  # x
    movq %r14, %rax
    subq %rdx, %rax  # t = total - x
    testb $1, %al
    jnz .LgetLargestOutliernext
    movq %rax, %r12
    sarq $1, %r12  # y = t / 2
    movq %rbx, %rdi
    movl %r13d, %esi
    movq %r12, %rdx
    call lb
    movl %eax, %r10d  # lower bound
    movq %rbx, %rdi
    movl %r13d, %esi
    movq %r12, %rdx
    call ub
    subl %r10d, %eax  # count[y]
    testl %eax, %eax
    jz .LgetLargestOutliernext
    movslq (%rbx,%rbp,4), %rdx  # 重新取 x
    cmpq %rdx, %r12
    jne .LgetLargestOutliervalid
    cmpl $2, %eax
    jl .LgetLargestOutliernext
.LgetLargestOutliervalid:
    cmpq %r15, %rdx
    cmovgq %rdx, %r15
.LgetLargestOutliernext:
    incl %ebp
    jmp .LgetLargestOutlierloop
.LgetLargestOutlierdone:
    movq %r15, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # 第一个 >= key 的下标
lb:
    pushq %r9
    xorl %eax, %eax
    movl %esi, %ecx
.Llbl:
    cmpl %ecx, %eax
    jge .Llbd
    movl %eax, %r8d
    addl %ecx, %r8d
    shrl $1, %r8d
    movslq (%rdi,%r8,4), %r9
    cmpq %rdx, %r9
    jl .Llbright
    movl %r8d, %ecx
    jmp .Llbl
.Llbright:
    leal 1(%r8), %eax
    jmp .Llbl
.Llbd:
    popq %r9
    ret
    # 第一个 > key 的下标
ub:
    pushq %r9
    xorl %eax, %eax
    movl %esi, %ecx
.Lubl:
    cmpl %ecx, %eax
    jge .Lubd
    movl %eax, %r8d
    addl %ecx, %r8d
    shrl $1, %r8d
    movslq (%rdi,%r8,4), %r9
    cmpq %rdx, %r9
    jle .Lubright
    movl %r8d, %ecx
    jmp .Lubl
.Lubright:
    leal 1(%r8), %eax
    jmp .Lubl
.Lubd:
    popq %r9
    ret
    # 升序堆排序的 sift down，end 为开区间
sift_int:
    movl %esi, %eax
    movl (%rdi,%rax,4), %r8d
.Lsift_intloop:
    leal 1(,%rax,2), %ecx
    cmpl %edx, %ecx
    jge .Lsift_intplace
    leal 1(%rcx), %r9d
    cmpl %edx, %r9d
    jge .Lsift_intno_right
    movl (%rdi,%rcx,4), %r10d
    movl (%rdi,%r9,4), %r11d
    cmpl %r10d, %r11d
    jle .Lsift_intno_right
    movl %r9d, %ecx
.Lsift_intno_right:
    movl (%rdi,%rcx,4), %r9d
    cmpl %r9d, %r8d
    jge .Lsift_intplace
    movl %r9d, (%rdi,%rax,4)
    movl %ecx, %eax
    jmp .Lsift_intloop
.Lsift_intplace:
    movl %r8d, (%rdi,%rax,4)
    ret
    .section .note.GNU-stack,"",@progbits

