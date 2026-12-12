# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3399. Smallest Substring With Identical Characters II
    # int minLength(char *s, int numOps)
    # 二分答案 L，判定用贪心：
    #   - L == 1 时，目标是没有相邻相同字符，只能是 '0'/'1' 交替，
    #     取两种交替模式里失配数的较小者；
    #   - L >= 2 时，每段连续相同字符长度 run 需要 run / (L + 1) 次翻转。
    #
    # System V AMD64 ABI: rdi = s, esi = numOps
    .text
    .globl minLength
minLength:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r13d  # numOps
    xorl %eax, %eax
.LminLengthslen:
    cmpb $0, (%rdi,%rax,1)
    je .LminLengthslen_done
    incl %eax
    jmp .LminLengthslen
.LminLengthslen_done:
    movl %eax, %r12d  # n
    movl $1, %ebx  # lo
    movl %r12d, %ebp  # hi
.LminLengthbs:
    cmpl %ebp, %ebx
    jge .LminLengthbs_done
    leal (%rbx,%rbp,1), %r14d
    sarl $1, %r14d  # mid
    movl %r14d, %ecx
    call ml2_check
    testl %eax, %eax
    jz .LminLengthbs_lo
    movl %r14d, %ebp
    jmp .LminLengthbs
.LminLengthbs_lo:
    leal 1(%r14), %ebx
    jmp .LminLengthbs
.LminLengthbs_done:
    movl %ebx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # 判定：rdi = s，ecx = L，r12d = n，r13d = numOps；返回 eax = 1/0
ml2_check:
    cmpl $1, %ecx
    jne .Lml2_checkgeneral
    xorl %r8d, %r8d  # 与 "0101..." 的失配数
    xorl %r9d, %r9d
.Lml2_checkalt:
    cmpl %r12d, %r9d
    jge .Lml2_checkalt_done
    movl %r9d, %eax
    andl $1, %eax
    addl $48, %eax
    cmpb (%rdi,%r9,1), %al
    je .Lml2_checkalt_next
    incl %r8d
.Lml2_checkalt_next:
    incl %r9d
    jmp .Lml2_checkalt
.Lml2_checkalt_done:
    movl %r12d, %eax
    subl %r8d, %eax  # 与 "1010..." 的失配数
    cmpl %eax, %r8d
    jle .Lml2_checkalt_use0
    movl %eax, %r8d
.Lml2_checkalt_use0:
    xorl %eax, %eax
    cmpl %r13d, %r8d
    jg .Lml2_checkcret
    movl $1, %eax
.Lml2_checkcret:
    ret
.Lml2_checkgeneral:
    leal 1(%rcx), %r10d  # L + 1
    xorl %r8d, %r8d  # 需要的翻转总数
    xorl %r9d, %r9d
.Lml2_checkgr_scan:
    cmpl %r12d, %r9d
    jge .Lml2_checkgr_done
    movb (%rdi,%r9,1), %al
    movl %r9d, %r11d
.Lml2_checkgr_run:
    incl %r11d
    cmpl %r12d, %r11d
    jge .Lml2_checkgr_end
    cmpb (%rdi,%r11,1), %al
    je .Lml2_checkgr_run
.Lml2_checkgr_end:
    movl %r11d, %eax
    subl %r9d, %eax
    xorl %edx, %edx
    divl %r10d
    addl %eax, %r8d
    movl %r11d, %r9d
    jmp .Lml2_checkgr_scan
.Lml2_checkgr_done:
    xorl %eax, %eax
    cmpl %r13d, %r8d
    jg .Lml2_checkgret
    movl $1, %eax
.Lml2_checkgret:
    ret
    .section .note.GNU-stack,"",@progbits

