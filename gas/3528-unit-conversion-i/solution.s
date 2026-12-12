# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3528. Unit Conversion I
    # int *baseUnitConversions(int **conversions, int conversionsSize,
    #                          int *conversionsColSize, int *returnSize)
    # conversions 是根为 0 的有向树：1 source = factor target。
    # 从 0 开始 BFS，result[target] = result[source] * factor mod 1e9+7。
    #
    # System V AMD64 ABI:
    #   rdi = conversions, esi = conversionsSize, rdx = conversionsColSize,
    #   rcx = returnSize
    .bss
    .balign 4
uc_head:
    .zero 100005 * 4
uc_to:
    .zero 100005 * 4
uc_w:
    .zero 100005 * 4
uc_next:
    .zero 100005 * 4
uc_res:
    .zero 100005 * 4
uc_queue:
    .zero 100005 * 4
    .text
    .globl baseUnitConversions
baseUnitConversions:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # conversions
    movl %esi, %r13d  # 边数
    leal 1(%r13d), %r14d  # 单位数 n
    movq %rcx, (%rsp)  # returnSize 指针
    leaq uc_head(%rip), %rbx
    leaq uc_res(%rip), %rbp
    leaq uc_queue(%rip), %r15
    leaq uc_to(%rip), %r8
    leaq uc_w(%rip), %r9
    leaq uc_next(%rip), %r10
    # 初始化 head = -1，result = 0
    xorl %ecx, %ecx
.LbaseUnitConversionsinit:
    cmpl %r14d, %ecx
    jge .LbaseUnitConversionsinit_done
    movl $-1, (%rbx,%rcx,4)
    movl $0, (%rbp,%rcx,4)
    incl %ecx
    jmp .LbaseUnitConversionsinit
.LbaseUnitConversionsinit_done:
    # 建立邻接表
    xorl %ecx, %ecx
.LbaseUnitConversionsedge:
    cmpl %r13d, %ecx
    jge .LbaseUnitConversionsbuilt
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rsi
    movl (%rsi), %edx  # source
    movl 4(%rsi), %edi  # target
    movl 8(%rsi), %r11d  # factor
    movslq %edx, %rdx
    movl %edi, (%r8,%rax,4)
    movl %r11d, (%r9,%rax,4)
    movl (%rbx,%rdx,4), %esi
    movl %esi, (%r10,%rax,4)
    movl %ecx, (%rbx,%rdx,4)
    incl %ecx
    jmp .LbaseUnitConversionsedge
.LbaseUnitConversionsbuilt:
    # BFS，result[0] = 1
    movl $1, (%rbp)
    xorl %esi, %esi  # 队首
    xorl %r13d, %r13d  # 队尾（复用边数寄存器）
    movl $0, (%r15)
    incl %r13d
.LbaseUnitConversionsbfs:
    cmpl %r13d, %esi
    jge .LbaseUnitConversionsbfs_done
    movslq %esi, %rax
    movl (%r15,%rax,4), %eax  # u
    incl %esi
    movslq %eax, %rcx
    movl (%rbp,%rcx,4), %eax  # result[u]
    movl %eax, 8(%rsp)
    movl (%rbx,%rcx,4), %r11d  # e = head[u]
.LbaseUnitConversionsedge_loop:
    cmpl $-1, %r11d
    je .LbaseUnitConversionsbfs
    movslq %r11d, %rax
    movl (%r8,%rax,4), %edi  # v
    movslq %edi, %rdi
    movl (%r10,%rax,4), %r11d  # next[e]
    movl (%r9,%rax,4), %edx  # factor
    movl 8(%rsp), %eax
    imulq %rdx, %rax
    xorl %edx, %edx
    movq $1000000007, %rcx
    divq %rcx
    movl %edx, (%rbp,%rdi,4)  # result[v] = 余数
    movslq %r13d, %rdx
    movl %edi, (%r15,%rdx,4)
    incl %r13d
    jmp .LbaseUnitConversionsedge_loop
.LbaseUnitConversionsbfs_done:
    movq (%rsp), %rax
    movl %r14d, (%rax)  # returnSize = n
    movq %rbp, %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

