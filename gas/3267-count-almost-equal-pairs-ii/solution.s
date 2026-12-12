# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3267. Count Almost Equal Pairs II
    # int countPairs(int *nums, int numsSize)
    # 每个数补前导零到 10 位，按排序后的数字多重集合分组，
    # 组内两两比较：不同位数为 0，或恰为 2 且交叉相等。
    # 组内比较避免了每次重新拆数字。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .bss
    .balign 16
rp_raw:
    .zero 5000*10 * 1
rp_srt:
    .zero 5000*10 * 1
    .text
    .globl countPairs
countPairs:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    # 清空静态缓冲区（只清使用的部分）
    movq %rdi, %r14
    leaq rp_raw(%rip), %rdi
    xorl %eax, %eax
    movl %esi, %ecx
    imull $10, %ecx, %ecx
    rep stosb
    leaq rp_srt(%rip), %rdi
    xorl %eax, %eax
    movl %esi, %ecx
    imull $10, %ecx, %ecx
    rep stosb
    movq %r14, %rdi
    # 预处理：拆分数字并排序成签名
    leaq rp_raw(%rip), %r10
    leaq rp_srt(%rip), %r11
    xorl %r8d, %r8d
.LcountPairspre:
    cmpl %esi, %r8d
    jge .LcountPairspre_done
    movl $10, %r13d
    leaq (%r8,%r8,4), %r9
    addq %r9, %r9  # i * 10
    leaq (%r10,%r9,1), %r14  # raw 目标
    movq $0, (%r14)
    movw $0, 8(%r14)
    movl (%rdi,%r8,4), %eax
    xorl %r12d, %r12d
.LcountPairspre_digits:
    xorl %edx, %edx
    divl %r13d
    movb %dl, (%r14,%r12,1)
    incl %r12d
    testl %eax, %eax
    jnz .LcountPairspre_digits
    leaq (%r11,%r9,1), %r15  # srt 目标
    xorl %ecx, %ecx
.LcountPairscopy:
    cmpl $10, %ecx
    jge .LcountPairssort
    movb (%r14,%rcx,1), %al
    movb %al, (%r15,%rcx,1)
    incl %ecx
    jmp .LcountPairscopy
.LcountPairssort:
    movl $1, %ecx
.LcountPairsso:
    cmpl $10, %ecx
    jge .LcountPairspre_next
    movb (%r15,%rcx,1), %al
    movl %ecx, %edx
.LcountPairssi:
    testl %edx, %edx
    jz .LcountPairssp
    movb -1(%r15,%rdx,1), %r13b
    cmpb %al, %r13b
    jle .LcountPairssp
    movb %r13b, (%r15,%rdx,1)
    decl %edx
    jmp .LcountPairssi
.LcountPairssp:
    movb %al, (%r15,%rdx,1)
    incl %ecx
    jmp .LcountPairsso
.LcountPairspre_next:
    incl %r8d
    jmp .LcountPairspre
.LcountPairspre_done:
    leaq rp_raw(%rip), %rbx
    leaq rp_srt(%rip), %r12
    xorl %r10d, %r10d  # ans
    xorl %r8d, %r8d  # i
.LcountPairsouter:
    leal 1(%r8), %eax
    cmpl %esi, %eax
    jge .LcountPairsdone
    movl %eax, %r11d  # j
.LcountPairsinner:
    cmpl %esi, %r11d
    jge .LcountPairsnext_i
    # 比较签名
    leaq (%r8,%r8,4), %r9
    addq %r9, %r9
    addq %r12, %r9  # &srt[i*10]
    leaq (%r11,%r11,4), %rdi
    addq %rdi, %rdi
    addq %r12, %rdi  # &srt[j*10]
    xorl %r15d, %r15d
.LcountPairss_cmp:
    cmpl $10, %r15d
    jge .LcountPairssame
    movb (%r9,%r15,1), %al
    movb (%rdi,%r15,1), %dl
    cmpb %dl, %al
    jne .LcountPairsnext_j
    incl %r15d
    jmp .LcountPairss_cmp
.LcountPairssame:
    leaq (%r8,%r8,4), %r9
    addq %r9, %r9
    addq %rbx, %r9  # &raw[i*10]
    leaq (%r11,%r11,4), %rdi
    addq %rdi, %rdi
    addq %rbx, %rdi  # &raw[j*10]
    xorl %ecx, %ecx  # 不同位数
    xorl %ebp, %ebp  # 第一个不同位
    xorl %r15d, %r15d
.LcountPairsm_cmp:
    cmpl $10, %r15d
    jge .LcountPairsm_done
    movb (%r9,%r15,1), %al
    movb (%rdi,%r15,1), %dl
    cmpb %dl, %al
    je .LcountPairsm_next
    incl %ecx
    cmpl $1, %ecx
    jne .LcountPairsm_second
    movl %r15d, %ebp
    jmp .LcountPairsm_next
.LcountPairsm_second:
    cmpl $2, %ecx
    jne .LcountPairsnext_j
    movb (%r9,%rbp,1), %al
    cmpb (%rdi,%r15,1), %al
    jne .LcountPairsnext_j
    movb (%rdi,%rbp,1), %al
    cmpb (%r9,%r15,1), %al
    jne .LcountPairsnext_j
.LcountPairsm_next:
    incl %r15d
    jmp .LcountPairsm_cmp
.LcountPairsm_done:
    testl %ecx, %ecx
    je .LcountPairsok
    cmpl $2, %ecx
    jne .LcountPairsnext_j
.LcountPairsok:
    incl %r10d
.LcountPairsnext_j:
    incl %r11d
    jmp .LcountPairsinner
.LcountPairsnext_i:
    incl %r8d
    jmp .LcountPairsouter
.LcountPairsdone:
    movl %r10d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

