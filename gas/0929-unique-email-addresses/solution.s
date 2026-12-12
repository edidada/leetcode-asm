# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 929. Unique Email Addresses
    # int numUniqueEmails(char **emails, int emailsSize)
    # 规范本地部分（去 '.'、截断 '+' 之后），域名原样保留，再把规范化结果去重计数。
    #
    # System V AMD64 ABI: rdi = emails, esi = emailsSize
    .bss
    .balign 8
ue_store:
    .zero 100000 * 1
ue_off:
    .zero 1005 * 4
ue_len:
    .zero 1005 * 4
ue_tmp:
    .zero 2100 * 1
    .text
    .globl numUniqueEmailAddresses
numUniqueEmailAddresses:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # emails
    movl %esi, %r13d  # n
    leaq ue_store(%rip), %r14
    leaq ue_off(%rip), %rbx
    leaq ue_len(%rip), %r15
    xorl %r8d, %r8d  # 已保存条数
    xorl %r9d, %r9d  # 存储写入位置
    xorl %ecx, %ecx
.LnumUniqueEmailAddresseseach:
    cmpl %r13d, %ecx
    jge .LnumUniqueEmailAddressesdone
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rsi
    leaq ue_tmp(%rip), %rdi
    xorl %edx, %edx  # 临时长度
    xorl %r10d, %r10d
.LnumUniqueEmailAddresseslocal:
    movzbl (%rsi,%r10,1), %eax
    testl %eax, %eax
    jz .LnumUniqueEmailAddressescheck
    cmpl $64, %eax  # '@'
    je .LnumUniqueEmailAddressesdomain
    cmpl $46, %eax  # '.'
    je .LnumUniqueEmailAddresseslskip
    cmpl $43, %eax  # '+'
    je .LnumUniqueEmailAddressesplus
    movslq %edx, %r11
    movb %al, (%rdi,%r11,1)
    incl %edx
.LnumUniqueEmailAddresseslskip:
    incl %r10d
    jmp .LnumUniqueEmailAddresseslocal
.LnumUniqueEmailAddressesplus:
.LnumUniqueEmailAddressesskip:
    movzbl (%rsi,%r10,1), %eax
    cmpl $64, %eax
    je .LnumUniqueEmailAddressesdomain
    incl %r10d
    jmp .LnumUniqueEmailAddressesskip
.LnumUniqueEmailAddressesdomain:
    movzbl (%rsi,%r10,1), %eax
    testl %eax, %eax
    jz .LnumUniqueEmailAddressescheck
    movslq %edx, %r11
    movb %al, (%rdi,%r11,1)
    incl %edx
    incl %r10d
    jmp .LnumUniqueEmailAddressesdomain
.LnumUniqueEmailAddressescheck:
    xorl %r11d, %r11d
.LnumUniqueEmailAddressescmpentry:
    cmpl %r8d, %r11d
    jge .LnumUniqueEmailAddressesnewentry
    movslq %r11d, %rax
    cmpl (%r15,%rax,4), %edx
    jne .LnumUniqueEmailAddressescmpnext
    movslq (%rbx,%rax,4), %r10
    addq %r14, %r10
    xorl %esi, %esi
.LnumUniqueEmailAddressesbc:
    cmpl %edx, %esi
    jge .LnumUniqueEmailAddressesdup
    leaq ue_tmp(%rip), %rdi
    movzbl (%rdi,%rsi,1), %ebp
    movzbl (%r10,%rsi,1), %eax
    cmpl %eax, %ebp
    jne .LnumUniqueEmailAddressescmpnext
    incl %esi
    jmp .LnumUniqueEmailAddressesbc
.LnumUniqueEmailAddressesdup:
    jmp .LnumUniqueEmailAddressesnextmail
.LnumUniqueEmailAddressescmpnext:
    incl %r11d
    jmp .LnumUniqueEmailAddressescmpentry
.LnumUniqueEmailAddressesnewentry:
    movslq %r8d, %rax
    movl %r9d, (%rbx,%rax,4)
    movl %edx, (%r15,%rax,4)
    xorl %esi, %esi
.LnumUniqueEmailAddressesst:
    cmpl %edx, %esi
    jge .LnumUniqueEmailAddressesstored
    leaq ue_tmp(%rip), %rdi
    movzbl (%rdi,%rsi,1), %eax
    movslq %r9d, %r10
    addq %r14, %r10
    movb %al, (%r10,%rsi,1)
    incl %esi
    jmp .LnumUniqueEmailAddressesst
.LnumUniqueEmailAddressesstored:
    addl %edx, %r9d
    incl %r8d
.LnumUniqueEmailAddressesnextmail:
    incl %ecx
    jmp .LnumUniqueEmailAddresseseach
.LnumUniqueEmailAddressesdone:
    movl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

