# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3623. Count Number of Trapezoids I
    # int countTrapezoids(int **points, int pointsSize, int *pointsColSize)
    # 水平梯形要求有一对平行于 x 轴的边，因此两个底边必须分别位于不同的 y。
    # 按 y 分组，若某个 y 上有 v 个点，则能形成 C(v,2) 条水平边。
    # 扫描每个 y 组，把当前组的边数 t 与之前所有组边数之和 s 相乘累加。
    # 答案对 1e9+7 取模。
    #
    # System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize
    .bss
    .balign 8
ys:
    .zero 100005 * 4
    .text
    # 升序排序整数数组：rdi = a, esi = n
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
    .globl countTrapezoids
countTrapezoids:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %esi, %r12d  # n
    movq %rdi, %r13  # points
    leaq ys(%rip), %r14
    # 取出所有 y
    xorl %ecx, %ecx
.LcountTrapezoidscopy:
    cmpl %r12d, %ecx
    jge .LcountTrapezoidscopied
    movq (%r13,%rcx,8), %rax
    movl 4(%rax), %eax
    movl %eax, (%r14,%rcx,4)
    incl %ecx
    jmp .LcountTrapezoidscopy
.LcountTrapezoidscopied:
    movq %r14, %rdi
    movl %r12d, %esi
    call sort_ints
    xorl %ecx, %ecx  # i
    xorq %r8, %r8  # s = 之前所有组的边数之和（mod）
    xorq %r9, %r9  # ans
    movq $1000000007, %r10
.LcountTrapezoidsgroup:
    cmpl %r12d, %ecx
    jge .LcountTrapezoidsdone
    movl (%r14,%rcx,4), %eax
    movl %ecx, %edx
.LcountTrapezoidscount:
    cmpl %r12d, %edx
    jge .LcountTrapezoidscount_done
    cmpl %eax, (%r14,%rdx,4)
    jne .LcountTrapezoidscount_done
    incl %edx
    jmp .LcountTrapezoidscount
.LcountTrapezoidscount_done:
    subl %ecx, %edx  # v
    movl %edx, %r11d
    addl %edx, %ecx  # i 跳到下一组
    # t = v*(v-1)/2，然后取模
    movslq %r11d, %rax
    movq %rax, %rdx
    decq %rdx
    imulq %rdx, %rax
    shrq $1, %rax
    xorl %edx, %edx
    divq %r10
    movq %rdx, %r11  # t mod MOD
    # ans = (ans + s*t) mod MOD
    movq %r8, %rax
    imulq %r11, %rax
    addq %r9, %rax
    xorl %edx, %edx
    divq %r10
    movq %rdx, %r9
    # s = (s + t) mod MOD
    movq %r8, %rax
    addq %r11, %rax
    xorl %edx, %edx
    divq %r10
    movq %rdx, %r8
    jmp .LcountTrapezoidsgroup
.LcountTrapezoidsdone:
    movl %r9d, %eax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

