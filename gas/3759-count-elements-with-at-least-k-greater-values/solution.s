# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3759. Count Elements With at Least K Greater Values
    # int countElements(int *nums, int numsSize, int k)
    # 升序排序后按「相同值块」处理：块 [i, j) 的元素严格大于它的个数是 n - j，
    # 若 n - j >= k 则整块计入答案。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 8
vals:
    .zero 100005 * 4
    .text
    # 堆下沉：rdi = 数组, r9d = 起点, r10d = 堆大小
sift_int:
    leal 1(%r9,%r9,1), %eax
    cmpl %r10d, %eax
    jge .Lsift_intdone
    leal 1(%rax), %edx
    cmpl %r10d, %edx
    jge .Lsift_intcmp
    movl (%rdi,%rax,4), %ecx
    movl (%rdi,%rdx,4), %r11d
    cmpl %r11d, %ecx
    jge .Lsift_intcmp
    movl %edx, %eax
.Lsift_intcmp:
    movl (%rdi,%rax,4), %ecx
    movl (%rdi,%r9,4), %edx
    cmpl %ecx, %edx
    jge .Lsift_intdone
    movl %ecx, (%rdi,%r9,4)
    movl %edx, (%rdi,%rax,4)
    movl %eax, %r9d
    jmp sift_int
.Lsift_intdone:
    ret
    # 升序堆排序：rdi = 数组, esi = 元素个数
sort_ints:
    pushq %rbx
    movl %esi, %r8d
    shrl $1, %r8d
    decl %r8d
.Lsort_intsbuild:
    testl %r8d, %r8d
    js .Lsort_intsprep
    movl %r8d, %r9d
    movl %esi, %r10d
    call sift_int
    decl %r8d
    jmp .Lsort_intsbuild
.Lsort_intsprep:
    movl %esi, %r8d
    decl %r8d
.Lsort_intsextract:
    testl %r8d, %r8d
    jle .Lsort_intsdone
    movl (%rdi), %eax
    movl (%rdi,%r8,4), %ecx
    movl %ecx, (%rdi)
    movl %eax, (%rdi,%r8,4)
    xorl %r9d, %r9d
    movl %r8d, %r10d
    call sift_int
    decl %r8d
    jmp .Lsort_intsextract
.Lsort_intsdone:
    popq %rbx
    ret
    .globl countElements
countElements:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    leaq vals(%rip), %r14
    xorl %ecx, %ecx
.LcountElementscopy:
    cmpl %r12d, %ecx
    jge .LcountElementssort
    movl (%rdi,%rcx,4), %eax
    movl %eax, (%r14,%rcx,4)
    incl %ecx
    jmp .LcountElementscopy
.LcountElementssort:
    movq %r14, %rdi
    movl %r12d, %esi
    call sort_ints
    xorl %r8d, %r8d  # 答案
    xorl %ecx, %ecx  # 块起点
.LcountElementsblock:
    cmpl %r12d, %ecx
    jge .LcountElementsfin
    movl %ecx, %edx  # 块内游标
.LcountElementsscan:
    cmpl %r12d, %edx
    jge .LcountElementsblock_end
    movl (%r14,%rdx,4), %eax
    cmpl (%r14,%rcx,4), %eax
    jne .LcountElementsblock_end
    incl %edx
    jmp .LcountElementsscan
.LcountElementsblock_end:
    movl %r12d, %eax
    subl %edx, %eax
    cmpl %r13d, %eax
    jl .LcountElementsnext_block
    movl %edx, %eax
    subl %ecx, %eax
    addl %eax, %r8d
.LcountElementsnext_block:
    movl %edx, %ecx
    jmp .LcountElementsblock
.LcountElementsfin:
    movl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

