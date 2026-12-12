# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3365. Rearrange K Substrings to Form Target String
    # bool isPossibleToRearrange(char *s, char *t, int k)
    # s 和 t 都被切成 k 个长度相同的块。能重排 s 的块得到 t，当且仅当两块
    # 多重集合相同。把块下标排序（按块内容比较）后逐块比较即可。
    #
    # System V AMD64 ABI: rdi = s, rsi = t, edx = k
    .bss
    .balign 4
rs_sidx:
    .zero 100000 * 4
rs_tidx:
    .zero 100000 * 4
    .text
    .globl isPossibleToRearrange
isPossibleToRearrange:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # s
    movq %rsi, %r13  # t
    movl %edx, %r14d  # k
    # 求 s 的长度
    movq %r12, %r15
.LisPossibleToRearrangestrlen:
    cmpb $0, (%r15)
    je .LisPossibleToRearrangelen_done
    incq %r15
    jmp .LisPossibleToRearrangestrlen
.LisPossibleToRearrangelen_done:
    subq %r12, %r15  # n
    movl %r15d, %eax
    xorl %edx, %edx
    divl %r14d
    movl %eax, %ebp  # len = n / k
    leaq rs_sidx(%rip), %rbx
    leaq rs_tidx(%rip), %r10
    xorl %ecx, %ecx
.LisPossibleToRearrangeinit:
    cmpl %r14d, %ecx
    jge .LisPossibleToRearrangeinit_done
    movl %ecx, (%rbx,%rcx,4)
    movl %ecx, (%r10,%rcx,4)
    incl %ecx
    jmp .LisPossibleToRearrangeinit
.LisPossibleToRearrangeinit_done:
    # 分别排序两边的块下标
    movq %r12, %rdi
    movl %ebp, %esi
    movq %rbx, %rdx
    movl %r14d, %ecx
    call sort_idx
    leaq rs_tidx(%rip), %r10
    movq %r13, %rdi
    movl %ebp, %esi
    movq %r10, %rdx
    movl %r14d, %ecx
    call sort_idx
    leaq rs_sidx(%rip), %rbx
    leaq rs_tidx(%rip), %r10
    xorl %ecx, %ecx
.LisPossibleToRearrangecompare:
    cmpl %r14d, %ecx
    jge .LisPossibleToRearrangeok
    movl (%rbx,%rcx,4), %eax
    imull %ebp, %eax
    leaq (%r12,%rax,1), %rsi
    movl (%r10,%rcx,4), %eax
    imull %ebp, %eax
    leaq (%r13,%rax,1), %rdi
    xorl %edx, %edx
.LisPossibleToRearrangebyte_loop:
    cmpl %ebp, %edx
    jge .LisPossibleToRearrangeblock_ok
    movb (%rsi,%rdx,1), %al
    cmpb (%rdi,%rdx,1), %al
    jne .LisPossibleToRearrangebad
    incl %edx
    jmp .LisPossibleToRearrangebyte_loop
.LisPossibleToRearrangeblock_ok:
    incl %ecx
    jmp .LisPossibleToRearrangecompare
.LisPossibleToRearrangeok:
    movl $1, %eax
    jmp .LisPossibleToRearrangeret
.LisPossibleToRearrangebad:
    xorl %eax, %eax
.LisPossibleToRearrangeret:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # int blkcmp(char *base, int len, int i, int j)
    # 比较 base[i*len ..] 与 base[j*len ..]
blkcmp:
    movslq %edx, %r8
    imulq %rsi, %r8
    leaq (%rdi,%r8,1), %r9
    movslq %ecx, %r8
    imulq %rsi, %r8
    leaq (%rdi,%r8,1), %r10
    xorl %r8d, %r8d
.Lblkcmploop:
    cmpq %rsi, %r8
    jge .Lblkcmpequal
    movzbl (%r9,%r8,1), %eax
    movzbl (%r10,%r8,1), %r11d
    subl %r11d, %eax
    jnz .Lblkcmpdone
    incq %r8
    jmp .Lblkcmploop
.Lblkcmpequal:
    xorl %eax, %eax
.Lblkcmpdone:
    ret
    # void blk_sift(char *base, int len, int *arr, int start, int end)
    # end 为开区间；按块内容建立大顶堆
blk_sift:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # base
    movl %esi, %r13d  # len
    movq %rdx, %r14  # arr
    movl %r8d, %ebp  # end
    movl %ecx, %r15d  # root pos
    movl (%r14,%r15,4), %ebx  # root block index
.Lblk_siftloop:
    leal 1(%r15,%r15,1), %eax
    cmpl %ebp, %eax
    jge .Lblk_siftplace
    movl %eax, (%rsp)  # left pos
    leal 1(%rax), %eax
    cmpl %ebp, %eax
    jge .Lblk_siftbest_left
    # 两个孩子都存在，选较大的一个
    movl (%r14,%rax,4), %edx  # 右孩子块号
    movl (%rsp), %edi
    movl (%r14,%rdi,4), %ecx  # 左孩子块号
    movq %r12, %rdi
    movq %r13, %rsi
    call blkcmp
    testl %eax, %eax
    jle .Lblk_siftbest_left
    movl (%rsp), %eax
    incl %eax
    movl %eax, 4(%rsp)
    jmp .Lblk_siftcompare_root
.Lblk_siftbest_left:
    movl (%rsp), %eax
    movl %eax, 4(%rsp)
.Lblk_siftcompare_root:
    movl 4(%rsp), %eax
    movl (%r14,%rax,4), %edx  # 较大孩子块号
    movl %ebx, %ecx  # 根块号
    movq %r12, %rdi
    movq %r13, %rsi
    call blkcmp
    testl %eax, %eax
    jle .Lblk_siftplace
    movl 4(%rsp), %eax
    movl (%r14,%rax,4), %edx
    movl %edx, (%r14,%r15,4)
    movl %eax, %r15d
    jmp .Lblk_siftloop
.Lblk_siftplace:
    movl %ebx, (%r14,%r15,4)
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # void sort_idx(char *base, int len, int *arr, int count)
sort_idx:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # base
    movl %esi, %r13d  # len
    movq %rdx, %r14  # arr
    movl %ecx, %r15d  # count
    cmpl $2, %r15d
    jl .Lsort_idxret
    movl %r15d, %ebx
    shrl $1, %ebx
    decl %ebx
.Lsort_idxbuild:
    cmpl $0, %ebx
    jl .Lsort_idxbuild_done
    movq %r12, %rdi
    movl %r13d, %esi
    movq %r14, %rdx
    movl %ebx, %ecx
    movl %r15d, %r8d
    call blk_sift
    decl %ebx
    jmp .Lsort_idxbuild
.Lsort_idxbuild_done:
    movl %r15d, %ebx
    decl %ebx
.Lsort_idxextract:
    cmpl $0, %ebx
    jle .Lsort_idxret
    movl (%r14), %eax
    movl (%r14,%rbx,4), %ecx
    movl %ecx, (%r14)
    movl %eax, (%r14,%rbx,4)
    movq %r12, %rdi
    movl %r13d, %esi
    movq %r14, %rdx
    xorl %ecx, %ecx
    movl %ebx, %r8d
    call blk_sift
    decl %ebx
    jmp .Lsort_idxextract
.Lsort_idxret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

