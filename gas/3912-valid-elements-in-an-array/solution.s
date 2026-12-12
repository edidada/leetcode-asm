# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3912. Valid Elements in an Array
    # int *findValidElements(int *nums, int numsSize, int *returnSize)
    # 元素有效 = 严格大于左侧所有元素 或 严格大于右侧所有元素。
    # 先做后缀最大值，再从左扫描并维护「不含当前的前缀最大值」。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 8
ve_suf:
    .zero 100005 * 4
ve_out:
    .zero 100005 * 4
    .text
    .globl findValidElements
findValidElements:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdx, %r12  # returnSize
    leaq ve_suf(%rip), %r13
    movl %esi, %eax
    decl %eax
    movl $2147483648, %r9d
.LfindValidElementssuf:
    testl %eax, %eax
    js .LfindValidElementsscan
    movslq %eax, %r10
    movl (%rdi,%r10,4), %r11d
    cmpl %r9d, %r11d
    jle .LfindValidElementskeep
    movl %r11d, %r9d
.LfindValidElementskeep:
    movl %r9d, (%r13,%r10,4)
    decl %eax
    jmp .LfindValidElementssuf
.LfindValidElementsscan:
    leaq ve_out(%rip), %rbx
    movl $2147483648, %r9d  # 不含当前的前缀最大值
    xorl %ecx, %ecx
    xorl %r8d, %r8d  # 输出个数
.LfindValidElementseach:
    cmpl %esi, %ecx
    jge .LfindValidElementsdone
    movslq %ecx, %r10
    movl (%rdi,%r10,4), %r11d
    cmpl %r9d, %r11d
    jg .LfindValidElementsvalid
    leal 1(%rcx), %eax
    cmpl %esi, %eax
    jge .LfindValidElementsvalid  # 右侧为空，自动有效
    movslq %eax, %rax
    cmpl (%r13,%rax,4), %r11d
    jle .LfindValidElementsnext
.LfindValidElementsvalid:
    movslq %r8d, %rax
    movl %r11d, (%rbx,%rax,4)
    incl %r8d
.LfindValidElementsnext:
    cmpl %r9d, %r11d
    jle .LfindValidElementskept
    movl %r11d, %r9d
.LfindValidElementskept:
    incl %ecx
    jmp .LfindValidElementseach
.LfindValidElementsdone:
    movl %r8d, (%r12)
    movq %rbx, %rax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

