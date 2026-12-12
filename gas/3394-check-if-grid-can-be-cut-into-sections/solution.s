# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3394. Check if Grid can be Cut into Sections
    # bool checkValidCuts(int n, int **rectangles, int rectanglesSize,
    #                     int *rectanglesColSize)
    # 分别把矩形的 x 区间 [x1, x2]、y 区间 [y1, y2] 按起点排序，
    # 再看合并后的不相交区间组是否达到 3 组（区间首尾相接也算可以切开）。
    #
    # System V AMD64 ABI: edi = n, rsi = rectangles, edx = rectanglesSize,
    #                     rcx = rectanglesColSize
    .bss
    .balign 8
cc_kx:
    .zero 100005 * 8
cc_ky:
    .zero 100005 * 8
    .text
    .globl checkValidCuts
checkValidCuts:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edx, %r12d  # n = rectanglesSize
    movq %rsi, %r13  # rectangles
    xorl %ebx, %ebx
.LcheckValidCutsbuild:
    cmpl %r12d, %ebx
    jge .LcheckValidCutsbuilt
    movq (%r13,%rbx,8), %rax
    movl (%rax), %ecx  # x1
    movl 8(%rax), %edx  # x2
    movq %rcx, %r8
    shlq $32, %r8
    orq %rdx, %r8
    leaq cc_kx(%rip), %r9
    movq %r8, (%r9,%rbx,8)
    movl 4(%rax), %ecx  # y1
    movl 12(%rax), %edx  # y2
    movq %rcx, %r8
    shlq $32, %r8
    orq %rdx, %r8
    leaq cc_ky(%rip), %r9
    movq %r8, (%r9,%rbx,8)
    incl %ebx
    jmp .LcheckValidCutsbuild
.LcheckValidCutsbuilt:
    leaq cc_kx(%rip), %rdi
    movl %r12d, %esi
    call hs64
    leaq cc_kx(%rip), %rdi
    movl %r12d, %esi
    call count_groups
    cmpl $3, %eax
    jge .LcheckValidCutsyes
    leaq cc_ky(%rip), %rdi
    movl %r12d, %esi
    call hs64
    leaq cc_ky(%rip), %rdi
    movl %r12d, %esi
    call count_groups
    cmpl $3, %eax
    jge .LcheckValidCutsyes
    xorl %eax, %eax
    jmp .LcheckValidCutsout
.LcheckValidCutsyes:
    movl $1, %eax
.LcheckValidCutsout:
    popq %r13
    popq %r12
    popq %rbx
    ret
    # eax = 合并后不相交区间的组数；rdi = 键数组（(start << 32) | end），esi = n
count_groups:
    xorl %eax, %eax
    movq $-1, %r8  # cur_end
    xorl %ecx, %ecx
.Lcount_groupsloop:
    cmpl %esi, %ecx
    jge .Lcount_groupsret
    movq (%rdi,%rcx,8), %r9
    movq %r9, %r10
    shrq $32, %r10  # start
    movl %r9d, %r11d  # end
    cmpq %r8, %r10
    jl .Lcount_groupssame
    incl %eax
    movq %r11, %r8
    jmp .Lcount_groupsnext
.Lcount_groupssame:
    cmpq %r8, %r11
    jle .Lcount_groupsnext
    movq %r11, %r8
.Lcount_groupsnext:
    incl %ecx
    jmp .Lcount_groupsloop
.Lcount_groupsret:
    ret
    # hs64: 升序堆排序，rdi = qword 数组，esi = 元素个数
hs64:
    pushq %rbx
    movl %esi, %r11d
    cmpl $2, %r11d
    jl .Lhs64hdone
    movl %r11d, %ebx
    sarl $1, %ebx
    decl %ebx
.Lhs64hbuild:
    js .Lhs64hext_start
    movl %ebx, %r9d
    movl %r11d, %r10d
    call hs64_sift
    decl %ebx
    jmp .Lhs64hbuild
.Lhs64hext_start:
    movl %r11d, %ebx
    decl %ebx
.Lhs64hext:
    testl %ebx, %ebx
    jle .Lhs64hdone
    movq (%rdi), %rax
    movq (%rdi,%rbx,8), %rcx
    movq %rcx, (%rdi)
    movq %rax, (%rdi,%rbx,8)
    xorl %r9d, %r9d
    movl %ebx, %r10d
    call hs64_sift
    decl %ebx
    jmp .Lhs64hext
.Lhs64hdone:
    popq %rbx
    ret
    # rdi = 数组，r9d = 下沉起点，r10d = 堆大小
hs64_sift:
.Lhs64_siftsloop:
    leal 1(%r9,%r9,1), %eax
    cmpl %r10d, %eax
    jge .Lhs64_siftsret
    leal 1(%rax), %edx
    cmpl %r10d, %edx
    jge .Lhs64_siftschild
    movq (%rdi,%rax,8), %rcx
    movq (%rdi,%rdx,8), %rsi
    cmpq %rcx, %rsi
    jle .Lhs64_siftschild
    movl %edx, %eax
.Lhs64_siftschild:
    movq (%rdi,%rax,8), %rcx
    movq (%rdi,%r9,8), %rdx
    cmpq %rdx, %rcx
    jle .Lhs64_siftsret
    movq %rcx, (%rdi,%r9,8)
    movq %rdx, (%rdi,%rax,8)
    movl %eax, %r9d
    jmp .Lhs64_siftsloop
.Lhs64_siftsret:
    ret
    .section .note.GNU-stack,"",@progbits

