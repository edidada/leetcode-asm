# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1095. Find in Mountain Array
    # int findInMountainArray(int target, MountainArray* mountainArr)
    #
    # 先用二分找山顶（比较 mid 与 mid+1 的值），
    # 再在左半段（升序）二分找 target，找不到就去右半段（降序）二分。
    .bss
    .balign 4
fm_tmp:
    .zero 4 * 4
    .text
    .globl findInMountainArray
findInMountainArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movq %rsi, %r12
    movq %r12, %rdi
    call ma_len
    movl %eax, %r13d
    xorl %r14d, %r14d
    movl %r13d, %ebp
    decl %ebp
.LfindInMountainArraybs1:
    cmpl %ebp, %r14d
    jge .LfindInMountainArraypk
    leal (%r14d,%ebp,1), %eax
    shrl $1, %eax
    movl %eax, %r15d
    movq %r12, %rdi
    movl %r15d, %esi
    call ma_get
    movl %eax, (%rsp)
    movq %r12, %rdi
    leal 1(%r15d), %esi
    call ma_get
    movl (%rsp), %ecx
    cmpl %eax, %ecx
    jl .LfindInMountainArrayup
    movl %r15d, %ebp
    jmp .LfindInMountainArraybs1
.LfindInMountainArrayup:
    leal 1(%r15d), %r14d
    jmp .LfindInMountainArraybs1
.LfindInMountainArraypk:
    movl %ebp, %r14d
    xorl %r15d, %r15d
    movl %r14d, %ebp
.LfindInMountainArrayl1:
    cmpl %ebp, %r15d
    jg .LfindInMountainArrayl1d
    leal (%r15d,%ebp,1), %eax
    shrl $1, %eax
    movl %eax, 8(%rsp)
    movq %r12, %rdi
    movl %eax, %esi
    call ma_get
    movl 8(%rsp), %ecx
    cmpl %ebx, %eax
    jl .LfindInMountainArrayl1lo
    jg .LfindInMountainArrayl1hi
    movl %ecx, %eax
    jmp .LfindInMountainArrayret
.LfindInMountainArrayl1lo:
    leal 1(%ecx), %r15d
    jmp .LfindInMountainArrayl1
.LfindInMountainArrayl1hi:
    leal -1(%ecx), %ebp
    jmp .LfindInMountainArrayl1
.LfindInMountainArrayl1d:
    leal 1(%r14d), %r15d
    movl %r13d, %ebp
    decl %ebp
.LfindInMountainArrayl2:
    cmpl %ebp, %r15d
    jg .LfindInMountainArraynf
    leal (%r15d,%ebp,1), %eax
    shrl $1, %eax
    movl %eax, 8(%rsp)
    movq %r12, %rdi
    movl %eax, %esi
    call ma_get
    movl 8(%rsp), %ecx
    cmpl %ebx, %eax
    jg .LfindInMountainArrayl2lo
    jl .LfindInMountainArrayl2hi
    movl %ecx, %eax
    jmp .LfindInMountainArrayret
.LfindInMountainArrayl2lo:
    leal 1(%ecx), %r15d
    jmp .LfindInMountainArrayl2
.LfindInMountainArrayl2hi:
    leal -1(%ecx), %ebp
    jmp .LfindInMountainArrayl2
.LfindInMountainArraynf:
    movl $-1, %eax
.LfindInMountainArrayret:
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # int ma_get(MountainArray* a, int i) —— 尾调用接口里的 get
ma_get:
    movq 16(%rdi), %rax
    jmp *%rax
    # int ma_len(MountainArray* a) —— 尾调用接口里的 length
ma_len:
    movq 24(%rdi), %rax
    jmp *%rax
    .section .note.GNU-stack,"",@progbits

