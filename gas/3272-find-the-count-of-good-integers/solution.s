# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3272. Find the Count of Good Integers
    # long long countGoodIntegers(int n, int k)
    # 枚举回文串的前半部分构造回文，若能被 k 整除，则其数字多重集合可用；
    # 用哈希表对多重集合去重，每个新集合累加「长度为 n、无前导零的不同排列数」。
    #
    # System V AMD64 ABI: edi = n, esi = k, 返回值 rax
    .bss
    .balign 16
gd_tmp:
    .zero 16 * 1
gd_digits:
    .zero 16 * 1
gd_cnt:
    .zero 10 * 4
gd_h:
    .zero 1 * 4
gd_fact:
    .zero 11 * 8
    .balign 16
gd_hash:
    .zero 262144 * 8
    .text
    .globl countGoodIntegers
countGoodIntegers:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r14d  # n
    movl %esi, %r15d  # k
    # 阶乘表 0..10
    leaq gd_fact(%rip), %r8
    movq $1, (%r8)
    movl $1, %ecx
.LcountGoodIntegersfact:
    movq -8(%r8,%rcx,8), %rax
    imulq %rcx, %rax
    movq %rax, (%r8,%rcx,8)
    incl %ecx
    cmpl $10, %ecx
    jle .LcountGoodIntegersfact
    # 清空哈希表
    leaq gd_hash(%rip), %rdi
    xorl %eax, %eax
    movl $262144, %ecx
    rep stosq
    # h = (n + 1) / 2, start = 10^(h-1)
    leal 1(%r14), %eax
    shrl $1, %eax
    movl %eax, gd_h(%rip)
    movq $1, %r12
    movl %eax, %ecx
    decl %ecx
    jz .LcountGoodIntegersstart_done
.LcountGoodIntegersp10:
    imulq $10, %r12, %r12
    decl %ecx
    jnz .LcountGoodIntegersp10
.LcountGoodIntegersstart_done:
    movq %r12, %r13
    imulq $10, %r13, %r13  # end
    xorl %ebx, %ebx  # answer
.LcountGoodIntegersloop:
    cmpq %r13, %r12
    jge .LcountGoodIntegersdone
    # 半部分拆成数字（低位在前）
    movq %r12, %rax
    leaq gd_tmp(%rip), %rdi
    xorl %ecx, %ecx
.LcountGoodIntegersextract:
    xorl %edx, %edx
    movl $10, %r8d
    divq %r8
    movb %dl, (%rdi,%rcx,1)
    incl %ecx
    testq %rax, %rax
    jnz .LcountGoodIntegersextract
    # 构造回文
    leaq gd_digits(%rip), %rdi
    leaq gd_tmp(%rip), %rsi
    movl gd_h(%rip), %r9d
    xorl %ecx, %ecx
.LcountGoodIntegersmir1:
    cmpl %r9d, %ecx
    jge .LcountGoodIntegersmir2
    movl %r9d, %edx
    subl %ecx, %edx
    decl %edx
    movb (%rsi,%rdx,1), %al
    movb %al, (%rdi,%rcx,1)
    incl %ecx
    jmp .LcountGoodIntegersmir1
.LcountGoodIntegersmir2:
    movl %r9d, %ecx
.LcountGoodIntegersmir2l:
    cmpl %r14d, %ecx
    jge .LcountGoodIntegersvalue
    movl %r14d, %edx
    subl %ecx, %edx
    decl %edx
    movb (%rdi,%rdx,1), %al
    movb %al, (%rdi,%rcx,1)
    incl %ecx
    jmp .LcountGoodIntegersmir2l
.LcountGoodIntegersvalue:
    xorq %rax, %rax
    xorl %ecx, %ecx
.LcountGoodIntegersfold:
    cmpl %r14d, %ecx
    jge .LcountGoodIntegersmod
    imulq $10, %rax, %rax
    movzbl (%rdi,%rcx,1), %edx
    addq %rdx, %rax
    incl %ecx
    jmp .LcountGoodIntegersfold
.LcountGoodIntegersmod:
    xorl %edx, %edx
    movl %r15d, %r8d
    divq %r8
    testq %rdx, %rdx
    jnz .LcountGoodIntegersnext
    # 统计数字出现次数
    leaq gd_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $10, %ecx
.LcountGoodIntegersclr:
    movl %eax, -4(%rdi,%rcx,4)
    decl %ecx
    jnz .LcountGoodIntegersclr
    leaq gd_digits(%rip), %rsi
    xorl %ecx, %ecx
.LcountGoodIntegerscnt:
    cmpl %r14d, %ecx
    jge .LcountGoodIntegerssig
    movzbl (%rsi,%rcx,1), %edx
    incl (%rdi,%rdx,4)
    incl %ecx
    jmp .LcountGoodIntegerscnt
    # 打包签名：每个计数占 4 bit
.LcountGoodIntegerssig:
    xorq %r10, %r10
    xorl %r9d, %r9d
.LcountGoodIntegerssigl:
    cmpl $10, %r9d
    jge .LcountGoodIntegersinsert
    movl (%rdi,%r9,4), %eax
    movl %r9d, %ecx
    shll $2, %ecx
    movq %rax, %rdx
    shlq %cl, %rdx
    orq %rdx, %r10
    incl %r9d
    jmp .LcountGoodIntegerssigl
.LcountGoodIntegersinsert:
    movq %r10, %rax
    movq $11400714819323198485, %rdx
    imulq %rdx, %rax
    shrq $46, %rax
    leaq gd_hash(%rip), %rdi
.LcountGoodIntegersprobe:
    movq (%rdi,%rax,8), %rdx
    testq %rdx, %rdx
    jz .LcountGoodIntegersnew
    cmpq %r10, %rdx
    je .LcountGoodIntegersnext
    incq %rax
    andq $262143, %rax
    jmp .LcountGoodIntegersprobe
.LcountGoodIntegersnew:
    movq %r10, (%rdi,%rax,8)
    # 排列数 = n! / prod(cnt!)
    leaq gd_cnt(%rip), %rdi
    leaq gd_fact(%rip), %rsi
    movq (%rsi,%r14,8), %r8
    xorl %r9d, %r9d
.LcountGoodIntegerspdiv:
    cmpl $10, %r9d
    jge .LcountGoodIntegersplead
    movl (%rdi,%r9,4), %ecx
    movq (%rsi,%rcx,8), %r11
    movq %r8, %rax
    xorl %edx, %edx
    divq %r11
    movq %rax, %r8
    incl %r9d
    jmp .LcountGoodIntegerspdiv
.LcountGoodIntegersplead:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    jz .LcountGoodIntegersadd
    # 前导零排列数 = (n-1)! / ((cnt0-1)! * prod_{d>0} cnt[d]!)
    leal -1(%r14), %eax
    movq (%rsi,%rax,8), %r9
    decl %ecx
    movq (%rsi,%rcx,8), %r11
    movq %r9, %rax
    xorl %edx, %edx
    divq %r11
    movq %rax, %r9
    movl $1, %ecx
.LcountGoodIntegersldiv:
    cmpl $10, %ecx
    jge .LcountGoodIntegerssub
    movl (%rdi,%rcx,4), %eax
    movq (%rsi,%rax,8), %r11
    movq %r9, %rax
    xorl %edx, %edx
    divq %r11
    movq %rax, %r9
    incl %ecx
    jmp .LcountGoodIntegersldiv
.LcountGoodIntegerssub:
    subq %r9, %r8
.LcountGoodIntegersadd:
    addq %r8, %rbx
.LcountGoodIntegersnext:
    incq %r12
    jmp .LcountGoodIntegersloop
.LcountGoodIntegersdone:
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

