# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1296. Divide Array in Sets of K Consecutive Numbers
    # bool isPossibleDivide(int* nums, int numsSize, int k)
    #
    # 基数排序（两趟 16 位）+ 游程（runs）贪心：
    # 升序扫描，遇到还有剩余个数的值 v，就必须从这里起 c 组 v..v+k-1。
    .bss
    .balign 16
cnt96:
    .zero 65536 * 4
tmp96:
    .zero 100000 * 4
buf96:
    .zero 100000 * 4
vals96:
    .zero 100000 * 4
cnts96:
    .zero 100000 * 4
    .text
    # rdi = src, rsi = dst, edx = n, ecx = shift
radix16:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movq %rsi, %r12
    movl %edx, %r13d
    movl %ecx, %r14d
    leaq cnt96(%rip), %r15
    movq %r15, %rdi
    movl $65536, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %esi, %esi
.Lradix16c:
    cmpl %r13d, %esi
    jge .Lradix16p
    movl (%rbx,%rsi,4), %eax
    movl %r14d, %ecx
    shrl %cl, %eax
    andl $65535, %eax
    incl (%r15,%rax,4)
    incl %esi
    jmp .Lradix16c
.Lradix16p:
    xorl %esi, %esi
    xorl %edx, %edx
.Lradix16pp:
    cmpl $65536, %esi
    jge .Lradix16d
    movl (%r15,%rsi,4), %eax
    movl %edx, (%r15,%rsi,4)
    addl %eax, %edx
    incl %esi
    jmp .Lradix16pp
.Lradix16d:
    xorl %esi, %esi
.Lradix16dd:
    cmpl %r13d, %esi
    jge .Lradix16r
    movl (%rbx,%rsi,4), %edx
    movl %edx, %eax
    movl %r14d, %ecx
    shrl %cl, %eax
    andl $65535, %eax
    movl (%r15,%rax,4), %r8d
    movl %edx, (%r12,%r8,4)
    incl (%r15,%rax,4)
    incl %esi
    jmp .Lradix16dd
.Lradix16r:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .globl isPossibleDivide
isPossibleDivide:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    # n % k != 0 => 不可能
    movl %r12d, %eax
    xorl %edx, %edx
    divl %r13d
    testl %edx, %edx
    jnz .LisPossibleDividefalse_ret
    cmpl $1, %r13d
    jne .LisPossibleDividesort
    movl $1, %eax
    jmp .LisPossibleDivideret
.LisPossibleDividesort:
    movq %rbx, %rdi
    leaq tmp96(%rip), %rsi
    movl %r12d, %edx
    xorl %ecx, %ecx
    call radix16
    leaq tmp96(%rip), %rdi
    leaq buf96(%rip), %rsi
    movl %r12d, %edx
    movl $16, %ecx
    call radix16
    # ---- 构建 runs ----
    leaq vals96(%rip), %r14
    leaq cnts96(%rip), %r15
    xorl %r8d, %r8d  # 组数
    xorl %esi, %esi  # i
    leaq buf96(%rip), %rbx
.LisPossibleDividerun:
    cmpl %r12d, %esi
    jge .LisPossibleDividegr
    movl (%rbx,%rsi,4), %eax
    movl %eax, (%r14,%r8,4)
    xorl %edx, %edx
.LisPossibleDividern:
    cmpl %r12d, %esi
    jge .LisPossibleDividere
    cmpl %eax, (%rbx,%rsi,4)
    jne .LisPossibleDividere
    incl %edx
    incl %esi
    jmp .LisPossibleDividern
.LisPossibleDividere:
    movl %edx, (%r15,%r8,4)
    incl %r8d
    jmp .LisPossibleDividerun
.LisPossibleDividegr:
    # ---- 贪心消耗 ----
    xorl %ecx, %ecx  # i
.LisPossibleDividegl:
    cmpl %r8d, %ecx
    jge .LisPossibleDividetrue_ret
    movl (%r15,%rcx,4), %r9d  # c
    testl %r9d, %r9d
    jz .LisPossibleDividegln
    movl (%r14,%rcx,4), %r10d  # v
    movl $1, %edx
.LisPossibleDividegt:
    cmpl %r13d, %edx
    jge .LisPossibleDividegn
    movl %ecx, %esi
    addl %edx, %esi
    cmpl %r8d, %esi
    jge .LisPossibleDividefalse_ret
    movl (%r14,%rsi,4), %eax
    movl %r10d, %edi
    addl %edx, %edi
    cmpl %edi, %eax
    jne .LisPossibleDividefalse_ret
    movl (%r15,%rsi,4), %eax
    cmpl %r9d, %eax
    jl .LisPossibleDividefalse_ret
    subl %r9d, %eax
    movl %eax, (%r15,%rsi,4)
    incl %edx
    jmp .LisPossibleDividegt
.LisPossibleDividegn:
.LisPossibleDividegln:
    incl %ecx
    jmp .LisPossibleDividegl
.LisPossibleDividetrue_ret:
    movl $1, %eax
    jmp .LisPossibleDivideret
.LisPossibleDividefalse_ret:
    xorl %eax, %eax
.LisPossibleDivideret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

