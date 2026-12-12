# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3913. Sort Vowels by Frequency
    # char *sortVowels(char *s)
    # 统计 5 个元音的频次与首次出现位置，按 (频次降序, 首次位置升序) 生成字符序列，
    # 再把序列依次填回原串的元音位置。
    #
    # System V AMD64 ABI: rdi = s
    .section .rodata
sv_vowels:
    .ascii "aeiou"
    .bss
    .balign 8
sv_cnt:
    .zero 5 * 4
sv_first:
    .zero 5 * 4
sv_seq:
    .zero 100005 * 1
    .text
    .globl sortVowels
sortVowels:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    leaq sv_cnt(%rip), %r13
    leaq sv_first(%rip), %r14
    xorl %ecx, %ecx
.LsortVowelsinit:
    cmpl $5, %ecx
    jge .LsortVowelsscan
    movl $0, (%r13,%rcx,4)
    movl $-1, (%r14,%rcx,4)
    incl %ecx
    jmp .LsortVowelsinit
.LsortVowelsscan:
    xorl %ecx, %ecx
.LsortVowelswalk:
    movzbl (%r12,%rcx,1), %eax
    testl %eax, %eax
    jz .LsortVowelsbuild
    cmpl $97, %eax
    je .LsortVowelsv0
    cmpl $101, %eax
    je .LsortVowelsv1
    cmpl $105, %eax
    je .LsortVowelsv2
    cmpl $111, %eax
    je .LsortVowelsv3
    cmpl $117, %eax
    je .LsortVowelsv4
    jmp .LsortVowelscont
.LsortVowelsv0:
    xorl %edx, %edx
    jmp .LsortVowelshit
.LsortVowelsv1:
    movl $1, %edx
    jmp .LsortVowelshit
.LsortVowelsv2:
    movl $2, %edx
    jmp .LsortVowelshit
.LsortVowelsv3:
    movl $3, %edx
    jmp .LsortVowelshit
.LsortVowelsv4:
    movl $4, %edx
.LsortVowelshit:
    movslq %edx, %rax
    incl (%r13,%rax,4)
    cmpl $-1, (%r14,%rax,4)
    jne .LsortVowelscont
    movl %ecx, (%r14,%rax,4)
.LsortVowelscont:
    incl %ecx
    jmp .LsortVowelswalk
.LsortVowelsbuild:
    leaq sv_seq(%rip), %rbx
    xorl %r15d, %r15d  # 序列长度
    xorl %r8d, %r8d  # 已挑选的元音个数
.LsortVowelspickloop:
    cmpl $5, %r8d
    jge .LsortVowelsrewrite
    movl $-1, %r9d  # 最优下标
    movl $0, %r10d  # 最优频次
    movl $2147483647, %r11d  # 最优首次位置
    xorl %ecx, %ecx
.LsortVowelspick:
    cmpl $5, %ecx
    jge .LsortVowelspickdone
    movslq %ecx, %rax
    movl (%r13,%rax,4), %edx
    testl %edx, %edx
    jz .LsortVowelspicknext
    cmpl %edx, %r10d
    jl .LsortVowelstake
    jg .LsortVowelspicknext
    movl (%r14,%rax,4), %esi
    cmpl %r11d, %esi
    jge .LsortVowelspicknext
.LsortVowelstake:
    movl %edx, %r10d
    movl (%r14,%rax,4), %esi
    movl %esi, %r11d
    movl %ecx, %r9d
.LsortVowelspicknext:
    incl %ecx
    jmp .LsortVowelspick
.LsortVowelspickdone:
    cmpl $0, %r9d
    jl .LsortVowelsrewrite
    movslq %r9d, %rax
    movl (%r13,%rax,4), %edx
    movl $0, (%r13,%rax,4)
    leaq sv_vowels(%rip), %rsi
    movzbl (%rsi,%r9,1), %eax
    xorl %ecx, %ecx
.LsortVowelsapp:
    cmpl %edx, %ecx
    jge .LsortVowelsnextk
    movslq %r15d, %rsi
    movb %al, (%rbx,%rsi,1)
    incl %r15d
    incl %ecx
    jmp .LsortVowelsapp
.LsortVowelsnextk:
    incl %r8d
    jmp .LsortVowelspickloop
.LsortVowelsrewrite:
    xorl %ecx, %ecx
    xorl %r8d, %r8d  # 序列游标
.LsortVowelsrwalk:
    movzbl (%r12,%rcx,1), %eax
    testl %eax, %eax
    jz .LsortVowelsdone
    cmpl $97, %eax
    je .LsortVowelsput
    cmpl $101, %eax
    je .LsortVowelsput
    cmpl $105, %eax
    je .LsortVowelsput
    cmpl $111, %eax
    je .LsortVowelsput
    cmpl $117, %eax
    jne .LsortVowelsrcont
.LsortVowelsput:
    movslq %r8d, %rdx
    movzbl (%rbx,%rdx,1), %eax
    movb %al, (%r12,%rcx,1)
    incl %r8d
.LsortVowelsrcont:
    incl %ecx
    jmp .LsortVowelsrwalk
.LsortVowelsdone:
    movq %r12, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

