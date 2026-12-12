# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1078. Occurrences After Bigram
    # char **findOcurrences(char *text, char *first, char *second, int *returnSize)
    # 先把 text 切成词表（指针 + 长度），再找连续三元组 (first, second, x)，把 x 拷入字符池。
    #
    # System V AMD64 ABI: rdi = text, rsi = first, rdx = second, rcx = returnSize
    .equ MAXW, 500
    .bss
    .balign 8
ob_wp:
    .zero 500 * 8
ob_wl:
    .zero 500 * 4
ob_n:
    .zero 1 * 4
ob_ans:
    .zero 500 * 8
ob_pool:
    .zero 4000 * 1
    .text
    .globl findOcurrences
findOcurrences:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rcx  # 暂存 returnSize
    movq %rsi, %r13  # first
    movq %rdx, %r14  # second
    leaq ob_wp(%rip), %r12  # 词指针数组
    leaq ob_wl(%rip), %r15  # 词长度数组
    leaq ob_ans(%rip), %r10  # 答案数组
    movq %rdi, %rsi  # text
    movq %r12, %rdi
    movq %r15, %rdx
    movl $0, ob_n(%rip)
    call tokenize2
    leaq ob_pool(%rip), %rbx
    xorl %r11d, %r11d  # 答案个数
    xorl %ebp, %ebp  # i
.LfindOcurrencesloop:
    movl ob_n(%rip), %eax
    subl $2, %eax
    cmpl %eax, %ebp
    jge .LfindOcurrencesdone
    movslq %ebp, %rax
    movq (%r12,%rax,8), %rsi
    movl (%r15,%rax,4), %r8d
    call streq
    testl %eax, %eax
    jz .LfindOcurrencesnext
    movslq %ebp, %rax
    incq %rax
    movq (%r12,%rax,8), %rsi
    movl (%r15,%rax,4), %r8d
    call streq2
    testl %eax, %eax
    jz .LfindOcurrencesnext
    movq %rbx, %r9  # 记录起点
    movslq %ebp, %rax
    addq $2, %rax
    movq (%r12,%rax,8), %rsi
    movl (%r15,%rax,4), %r8d
    xorl %ecx, %ecx
.LfindOcurrencescp:
    cmpl %r8d, %ecx
    jge .LfindOcurrencescpend
    movzbl (%rsi,%rcx,1), %eax
    movb %al, (%rbx)
    incq %rbx
    incl %ecx
    jmp .LfindOcurrencescp
.LfindOcurrencescpend:
    movb $0, (%rbx)
    incq %rbx
    movslq %r11d, %rax
    movq %r9, (%r10,%rax,8)
    incl %r11d
.LfindOcurrencesnext:
    incl %ebp
    jmp .LfindOcurrencesloop
.LfindOcurrencesdone:
    popq %rcx
    movl %r11d, (%rcx)
    movq %r10, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # tokenize2：rsi = 字符串，rdi = 指针数组，rdx = 长度数组，词数写在 ob_n
tokenize2:
    pushq %rbx
    xorl %ecx, %ecx  # 词起点
    xorl %r8d, %r8d  # 扫描位置
.Ltokenize2tc:
    movzbl (%rsi,%r8,1), %eax
    testl %eax, %eax
    jz .Ltokenize2te
    cmpl $32, %eax
    je .Ltokenize2ts
    incl %r8d
    jmp .Ltokenize2tc
.Ltokenize2ts:
    movl ob_n(%rip), %ebx
    movslq %ebx, %rax
    leaq (%rsi,%rcx,1), %r9
    movq %r9, (%rdi,%rax,8)
    movl %r8d, %r9d
    subl %ecx, %r9d
    movl %r9d, (%rdx,%rax,4)
    incl %ebx
    movl %ebx, ob_n(%rip)
    leal 1(%r8d), %ecx
    incl %r8d
    jmp .Ltokenize2tc
.Ltokenize2te:
    cmpl %ecx, %r8d
    jle .Ltokenize2td
    movl ob_n(%rip), %ebx
    movslq %ebx, %rax
    leaq (%rsi,%rcx,1), %r9
    movq %r9, (%rdi,%rax,8)
    movl %r8d, %r9d
    subl %ecx, %r9d
    movl %r9d, (%rdx,%rax,4)
    incl %ebx
    movl %ebx, ob_n(%rip)
.Ltokenize2td:
    popq %rbx
    ret
    # streq：rsi = 词指针，r8d = 词长；与 r13（first）比较，返回 eax=1/0
streq:
    xorl %ecx, %ecx
.Lstreqse:
    cmpl %r8d, %ecx
    jge .Lstreqsok
    movzbl (%r13,%rcx,1), %eax
    testl %eax, %eax
    jz .Lstreqsno
    movzbl (%rsi,%rcx,1), %edx
    cmpl %edx, %eax
    jne .Lstreqsno
    incl %ecx
    jmp .Lstreqse
.Lstreqsok:
    cmpb $0, (%r13,%rcx,1)
    jne .Lstreqsno
    movl $1, %eax
    ret
.Lstreqsno:
    xorl %eax, %eax
    ret
    # streq2：与 r14（second）比较
streq2:
    xorl %ecx, %ecx
.Lstreq2se2:
    cmpl %r8d, %ecx
    jge .Lstreq2sok2
    movzbl (%r14,%rcx,1), %eax
    testl %eax, %eax
    jz .Lstreq2sno2
    movzbl (%rsi,%rcx,1), %edx
    cmpl %edx, %eax
    jne .Lstreq2sno2
    incl %ecx
    jmp .Lstreq2se2
.Lstreq2sok2:
    cmpb $0, (%r14,%rcx,1)
    jne .Lstreq2sno2
    movl $1, %eax
    ret
.Lstreq2sno2:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

