# LeetCode 3043. Find the Length of the Longest Common Prefix
# int longestCommonPrefix(int *arr1, int arr1Size, int *arr2, int arr2Size)
# 把 arr1 中所有数字的所有十进制前缀插入哈希集合，
# 再枚举 arr2 的每个前缀查询，取最大匹配长度。
#
# System V AMD64 ABI: rdi = arr1, esi = arr1Size,
#                     rdx = arr2, ecx = arr2Size, 返回值 eax

    .text
    .globl  longestCommonPrefix
    .type   longestCommonPrefix, @function
longestCommonPrefix:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # arr1
    movl    %esi, %r13d             # arr1Size
    movq    %rdx, %r14              # arr2
    movl    %ecx, %r15d             # arr2Size

    leaq    lcp_table(%rip), %rdi
    xorl    %eax, %eax
    movl    $1048576, %ecx
    cld
    rep stosl                       # 清空哈希表
    leaq    lcp_table(%rip), %rbx

    xorl    %ebp, %ebp
.Llcp_ins_loop:
    cmpl    %r13d, %ebp
    jge     .Llcp_query
    movl    (%r12,%rbp,4), %edi
    movq    %rbx, %rsi
    call    .Llcp_insert
    incl    %ebp
    jmp     .Llcp_ins_loop

.Llcp_query:
    xorl    %r13d, %r13d            # best
    xorl    %ebp, %ebp
.Llcp_q_loop:
    cmpl    %r15d, %ebp
    jge     .Llcp_finish
    movl    (%r14,%rbp,4), %edi
    movq    %rbx, %rsi
    call    .Llcp_check
    cmpl    %r13d, %eax
    jle     .Llcp_q_next
    movl    %eax, %r13d
.Llcp_q_next:
    incl    %ebp
    jmp     .Llcp_q_loop

.Llcp_finish:
    movl    %r13d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   longestCommonPrefix, .-longestCommonPrefix

# 插入 value 的所有十进制前缀：edi = value, rsi = 哈希表
.Llcp_insert:
    pushq   %rbx
    pushq   %rbp
    subq    $16, %rsp

    movl    %edi, %eax
    xorl    %ecx, %ecx
    movl    $10, %ebx
.Llcp_i_digits:
    xorl    %edx, %edx
    divl    %ebx
    movb    %dl, (%rsp,%rcx)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Llcp_i_digits

    xorl    %ebp, %ebp              # 当前前缀
    movl    %ecx, %edx
    decl    %edx
.Llcp_i_process:
    movzbl  (%rsp,%rdx), %eax
    imull   $10, %ebp
    addl    %eax, %ebp

    movl    %ebp, %eax
    imull   $0x1E35A7BD, %eax
    shrl    $12, %eax
.Llcp_i_probe:
    cmpl    $0, (%rsi,%rax,4)
    je      .Llcp_i_store
    cmpl    %ebp, (%rsi,%rax,4)
    je      .Llcp_i_next_digit
    incl    %eax
    andl    $1048575, %eax
    jmp     .Llcp_i_probe
.Llcp_i_store:
    movl    %ebp, (%rsi,%rax,4)
.Llcp_i_next_digit:
    decl    %edx
    jns     .Llcp_i_process

    addq    $16, %rsp
    popq    %rbp
    popq    %rbx
    ret

# 查询 value 的所有前缀：edi = value, rsi = 哈希表 -> eax = 最长匹配位数
.Llcp_check:
    pushq   %rbx
    pushq   %rbp
    subq    $16, %rsp

    movl    %edi, %eax
    xorl    %ecx, %ecx
    movl    $10, %ebx
.Llcp_c_digits:
    xorl    %edx, %edx
    divl    %ebx
    movb    %dl, (%rsp,%rcx)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Llcp_c_digits

    xorl    %ebp, %ebp              # 当前前缀
    movl    %ecx, %r8d
    decl    %r8d
    xorl    %r9d, %r9d              # best
.Llcp_c_process:
    movzbl  (%rsp,%r8), %eax
    imull   $10, %ebp
    addl    %eax, %ebp

    movl    %ecx, %r10d
    subl    %r8d, %r10d             # 当前前缀位数
    movl    %ebp, %eax
    imull   $0x1E35A7BD, %eax
    shrl    $12, %eax
.Llcp_c_probe:
    movl    (%rsi,%rax,4), %r11d
    testl   %r11d, %r11d
    jz      .Llcp_c_next_digit
    cmpl    %ebp, %r11d
    je      .Llcp_c_hit
    incl    %eax
    andl    $1048575, %eax
    jmp     .Llcp_c_probe
.Llcp_c_hit:
    cmpl    %r9d, %r10d
    jle     .Llcp_c_next_digit
    movl    %r10d, %r9d
.Llcp_c_next_digit:
    decl    %r8d
    jns     .Llcp_c_process

    movl    %r9d, %eax
    addq    $16, %rsp
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  4
lcp_table:
    .zero   4194304

    .section .note.GNU-stack,"",@progbits