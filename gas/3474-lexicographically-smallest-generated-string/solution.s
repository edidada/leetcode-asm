# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3474. Lexicographically Smallest Generated String
    # char *generateString(char *str1, char *str2)
    # word has length n+m-1.  First place every 'T' occurrence of str2, then
    # fill unknown positions with 'a'.  Finally, for every 'F' window that still
    # equals str2, change the rightmost still-modifiable position to 'b'.
    #
    # System V AMD64 ABI: rdi = str1, rsi = str2, return value rax
    .bss
    .balign 1
gs_word:
    .zero 11000 * 1
gs_mod:
    .zero 11000 * 1
gs_m:
    .zero 1 * 4
    .text
    .globl generateString
generateString:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # str1
    movq %rsi, %r13  # str2
    xorl %r15d, %r15d
.LgenerateStringlen1:
    cmpb $0, (%r12,%r15,1)
    je .LgenerateStringlen1_done
    incl %r15d
    jmp .LgenerateStringlen1
.LgenerateStringlen1_done:
    xorl %eax, %eax
.LgenerateStringlen2:
    cmpb $0, (%r13,%rax,1)
    je .LgenerateStringlen2_done
    incl %eax
    jmp .LgenerateStringlen2
.LgenerateStringlen2_done:
    movl %eax, gs_m(%rip)
    movl %r15d, %r14d
    addl %eax, %r14d
    decl %r14d  # L = n + m - 1
    leaq gs_word(%rip), %r9
    leaq gs_mod(%rip), %r10
    # clear word[0..L] and mod[0..L-1]
    xorl %ecx, %ecx
.LgenerateStringclear_word:
    cmpl %r14d, %ecx
    jg .LgenerateStringword_cleared
    movb $0, (%r9,%rcx,1)
    incl %ecx
    jmp .LgenerateStringclear_word
.LgenerateStringword_cleared:
    xorl %ecx, %ecx
.LgenerateStringclear_mod:
    cmpl %r14d, %ecx
    jge .LgenerateStringmod_cleared
    movb $1, (%r10,%rcx,1)
    incl %ecx
    jmp .LgenerateStringclear_mod
.LgenerateStringmod_cleared:
    # place all forced T windows
    xorl %ebx, %ebx  # i
.LgenerateStringt_loop:
    cmpl %r15d, %ebx
    jge .LgenerateStringt_done
    cmpb $84, (%r12,%rbx,1)
    jne .LgenerateStringt_next
    xorl %ebp, %ebp  # j
.LgenerateStringtj_loop:
    cmpl gs_m(%rip), %ebp
    jge .LgenerateStringt_next
    movslq %ebx, %r8
    addq %rbp, %r8  # pos = i + j
    movzbl (%r13,%rbp,1), %eax
    movzbl (%r9,%r8,1), %edx
    testl %edx, %edx
    jz .LgenerateStringt_store
    cmpl %eax, %edx
    jne .LgenerateStringfail
.LgenerateStringt_store:
    movb %al, (%r9,%r8,1)
    movb $0, (%r10,%r8,1)
    incl %ebp
    jmp .LgenerateStringtj_loop
.LgenerateStringt_next:
    incl %ebx
    jmp .LgenerateStringt_loop
.LgenerateStringt_done:
    # unknown positions become 'a'
    xorl %ecx, %ecx
.LgenerateStringfill_loop:
    cmpl %r14d, %ecx
    jge .LgenerateStringfill_done
    cmpb $0, (%r9,%rcx,1)
    jne .LgenerateStringfill_next
    movb $97, (%r9,%rcx,1)
.LgenerateStringfill_next:
    incl %ecx
    jmp .LgenerateStringfill_loop
.LgenerateStringfill_done:
    # verify F windows
    xorl %ebx, %ebx
.LgenerateStringf_loop:
    cmpl %r15d, %ebx
    jge .LgenerateStringsuccess
    cmpb $70, (%r12,%rbx,1)
    jne .LgenerateStringf_next
    movl $1, %ebp  # matched
    xorl %ecx, %ecx
.LgenerateStringfj_loop:
    cmpl gs_m(%rip), %ecx
    jge .LgenerateStringmatch_done
    movslq %ebx, %r8
    addq %rcx, %r8
    movzbl (%r9,%r8,1), %eax
    cmpb (%r13,%rcx,1), %al
    je .LgenerateStringfj_next
    xorl %ebp, %ebp
.LgenerateStringfj_next:
    incl %ecx
    jmp .LgenerateStringfj_loop
.LgenerateStringmatch_done:
    testl %ebp, %ebp
    jz .LgenerateStringf_next
    # change the rightmost modifiable character in this window
    movl gs_m(%rip), %eax
    leal -1(%rbx,%rax,1), %ecx
.LgenerateStringscan_mod:
    cmpl %ebx, %ecx
    jl .LgenerateStringfail
    cmpb $0, (%r10,%rcx,1)
    jne .LgenerateStringfix
    decl %ecx
    jmp .LgenerateStringscan_mod
.LgenerateStringfix:
    movb $98, (%r9,%rcx,1)
    movb $0, (%r10,%rcx,1)
.LgenerateStringf_next:
    incl %ebx
    jmp .LgenerateStringf_loop
.LgenerateStringsuccess:
    movslq %r14d, %rcx
    movb $0, (%r9,%rcx,1)
    movq %r9, %rax
    jmp .LgenerateStringout
.LgenerateStringfail:
    movb $0, (%r9)
    movq %r9, %rax
.LgenerateStringout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

