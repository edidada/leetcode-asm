# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3234. Count the Number of Substrings With Dominant Ones
    # int numberOfSubstrings(char *s)
    # 枚举每个起点 i，跳过开头的全 1 段后按“零的组”跳跃统计：
    # 若当前子串有 z 个 0、o 个 1，则需 o >= z*z。由于 z*z 超过 n 后
    # 不可能再满足，每个起点最多处理 O(sqrt(n)) 个零组。
    #
    # System V AMD64 ABI: rdi = s, 返回值 eax
    .bss
    .balign 4
nz_buf:
    .zero 100005 * 4
    .text
    .globl numberOfSubstrings
numberOfSubstrings:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    xorl %r13d, %r13d  # n = 0
.LnumberOfSubstringsscan:
    cmpb $0, (%r12,%r13,1)
    je .LnumberOfSubstringsscan_done
    incl %r13d
    jmp .LnumberOfSubstringsscan
.LnumberOfSubstringsscan_done:
    leaq nz_buf(%rip), %r14
    movl %r13d, %eax
    movl %eax, (%r14,%rax,4)  # nz[n] = n
    movl %r13d, %ecx
    decl %ecx
.LnumberOfSubstringsback:
    testl %ecx, %ecx
    js .LnumberOfSubstringsback_done
    cmpb $48, (%r12,%rcx,1)
    jne .LnumberOfSubstringsnot_zero
    movl %ecx, (%r14,%rcx,4)
    jmp .LnumberOfSubstringsback_next
.LnumberOfSubstringsnot_zero:
    movl 4(%r14,%rcx,4), %eax
    movl %eax, (%r14,%rcx,4)
.LnumberOfSubstringsback_next:
    decl %ecx
    jmp .LnumberOfSubstringsback
.LnumberOfSubstringsback_done:
    xorq %r15, %r15  # answer
    xorl %ebx, %ebx  # i = 0
.LnumberOfSubstringsouter:
    cmpl %r13d, %ebx
    jge .LnumberOfSubstringsdone
    movl (%r14,%rbx,4), %ecx  # j = 第一个 >= i 的 0
    movl %ecx, %eax
    subl %ebx, %eax
    movslq %eax, %rax
    addq %rax, %r15  # 以 i 开头的全 1 子串
    movq %rax, %r8  # ones_before = 首个 0 之前的 1 个数
    xorl %r9d, %r9d  # zeros = 0
.LnumberOfSubstringszero_loop:
    cmpl %r13d, %ecx
    jge .LnumberOfSubstringsnext_i
    incl %r9d
    leal 1(%rcx), %edx
    cmpl %r13d, %edx
    jge .LnumberOfSubstringsno_next
    movl (%r14,%rdx,4), %edx  # nj = 下一个 0
    jmp .LnumberOfSubstringshave_nj
.LnumberOfSubstringsno_next:
    movl %r13d, %edx
.LnumberOfSubstringshave_nj:
    movl %edx, %eax
    subl %ecx, %eax
    decl %eax  # run = nj - j - 1
    movl %r9d, %r10d
    imull %r10d, %r10d  # z * z
    movslq %r10d, %r10
    subq %r8, %r10  # need = z*z - ones
    jns .LnumberOfSubstringsneed_ok
    xorl %r10d, %r10d
.LnumberOfSubstringsneed_ok:
    movslq %eax, %r11  # run
    cmpq %r11, %r10
    jg .LnumberOfSubstringsno_contrib
    subq %r10, %r11
    incq %r11
    addq %r11, %r15
.LnumberOfSubstringsno_contrib:
    movslq %eax, %rax
    addq %rax, %r8  # ones_before += run
    movl %edx, %ecx  # j = nj
    movl %r9d, %r10d
    imull %r10d, %r10d
    cmpl %r13d, %r10d
    jle .LnumberOfSubstringszero_loop
.LnumberOfSubstringsnext_i:
    incl %ebx
    jmp .LnumberOfSubstringsouter
.LnumberOfSubstringsdone:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

