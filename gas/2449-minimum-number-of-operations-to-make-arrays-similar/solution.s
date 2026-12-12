# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2449. Minimum Number of Operations to Make Arrays Similar
    # long long makeSimilar(int* nums, int numsSize, int* target, int targetSize)
    #
    # 每次操作是数组内一个元素 +2、另一个 -2，奇偶性不变。
    # 因此把两数组分别按奇偶分成两组，各自排序后逐位配对，
    # 答案 = 所有正差值之和 / 2。
    .bss
oa:
    .zero 50005 * 4
ea:
    .zero 50005 * 4
ob:
    .zero 50005 * 4
eb:
    .zero 50005 * 4
    .text
    .globl makeSimilar
makeSimilar:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # nums
    movq %rdx, %r12  # target
    movl %esi, %r13d  # n
    xorl %r14d, %r14d  # odd 数量
    xorl %r15d, %r15d  # even 数量
    xorl %ecx, %ecx
.LmakeSimilarsp:
    cmpl %r13d, %ecx
    jge .LmakeSimilarspd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl (%r12,%rax,4), %r8d
    testl $1, %edx
    jz .LmakeSimilarpe
    leaq oa(%rip), %rdi
    leaq ob(%rip), %rsi
    movslq %r14d, %rax
    movl %edx, (%rdi,%rax,4)
    movl %r8d, (%rsi,%rax,4)
    incl %r14d
    jmp .LmakeSimilarnx
.LmakeSimilarpe:
    leaq ea(%rip), %rdi
    leaq eb(%rip), %rsi
    movslq %r15d, %rax
    movl %edx, (%rdi,%rax,4)
    movl %r8d, (%rsi,%rax,4)
    incl %r15d
.LmakeSimilarnx:
    incl %ecx
    jmp .LmakeSimilarsp
.LmakeSimilarspd:
    leaq oa(%rip), %rdi
    movl %r14d, %esi
    call sort_i32
    leaq ob(%rip), %rdi
    movl %r14d, %esi
    call sort_i32
    leaq ea(%rip), %rdi
    movl %r15d, %esi
    call sort_i32
    leaq eb(%rip), %rdi
    movl %r15d, %esi
    call sort_i32
    xorl %eax, %eax  # ans
    leaq oa(%rip), %rdi
    leaq ob(%rip), %rsi
    xorl %ecx, %ecx
.LmakeSimilarso:
    cmpl %r14d, %ecx
    jge .LmakeSimilarsod
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %r8d
    subl (%rdi,%rdx,4), %r8d
    jle .LmakeSimilarso1
    sarl $1, %r8d
    movslq %r8d, %r8
    addq %r8, %rax
.LmakeSimilarso1:
    incl %ecx
    jmp .LmakeSimilarso
.LmakeSimilarsod:
    leaq ea(%rip), %rdi
    leaq eb(%rip), %rsi
    xorl %ecx, %ecx
.LmakeSimilarse:
    cmpl %r15d, %ecx
    jge .LmakeSimilarsed
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %r8d
    subl (%rdi,%rdx,4), %r8d
    jle .LmakeSimilarse1
    sarl $1, %r8d
    movslq %r8d, %r8
    addq %r8, %rax
.LmakeSimilarse1:
    incl %ecx
    jmp .LmakeSimilarse
.LmakeSimilarsed:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_i32:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %r12d, %r13d
    sarl $1, %r13d
.Lsort_i32build:
    decl %r13d
    js .Lsort_i32bd
    movl %r13d, %r14d
    movl %r12d, %r15d
    call .Lsort_i32sift
    jmp .Lsort_i32build
.Lsort_i32bd:
    movl %r12d, %r13d
    decl %r13d
.Lsort_i32sort:
    cmpl $0, %r13d
    jle .Lsort_i32done
    movslq %r13d, %rax
    movl (%rbx), %ecx
    movl (%rbx,%rax,4), %edx
    movl %edx, (%rbx)
    movl %ecx, (%rbx,%rax,4)
    movl $0, %r14d
    movl %r13d, %r15d
    call .Lsort_i32sift
    decl %r13d
    jmp .Lsort_i32sort
.Lsort_i32done:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.Lsort_i32sift:
    movl %r14d, %eax
    addl %eax, %eax
    incl %eax
    cmpl %r15d, %eax
    jge .Lsort_i32sret
    movl %eax, %r8d
    leal 1(%rax), %ecx
    cmpl %r15d, %ecx
    jge .Lsort_i32noc
    movslq %eax, %rdx
    movl (%rbx,%rdx,4), %r9d
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r10d
    cmpl %r9d, %r10d
    jle .Lsort_i32noc
    movl %ecx, %r8d
.Lsort_i32noc:
    movslq %r14d, %rdx
    movl (%rbx,%rdx,4), %r9d
    movslq %r8d, %rdx
    movl (%rbx,%rdx,4), %r10d
    cmpl %r9d, %r10d
    jle .Lsort_i32sret
    movslq %r14d, %rdx
    movl (%rbx,%rdx,4), %ecx
    movl %r10d, (%rbx,%rdx,4)
    movslq %r8d, %rdx
    movl %ecx, (%rbx,%rdx,4)
    movl %r8d, %r14d
    jmp .Lsort_i32sift
.Lsort_i32sret:
    ret
    .section .note.GNU-stack,"",@progbits

