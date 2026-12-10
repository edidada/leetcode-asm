# LeetCode 2094. Finding 3-Digit Even Numbers
# int *findEvenNumbers(int *digits, int digitsSize, int *returnSize)
# 统计每个数字的出现次数，枚举 100..999 中的偶数，逐位检查计数，
# 检查时临时扣减、检查后恢复，避免重复使用同一个数字。
#
# System V AMD64 ABI: rdi = digits, esi = digitsSize, rdx = returnSize

    .text
    .globl  findEvenNumbers
    .type   findEvenNumbers, @function
findEvenNumbers:
    leaq    even_numbers_buffer(%rip), %r8
    movq    %rdx, %r10              # returnSize 指针
    subq    $40, %rsp               # 10 个 int 的计数数组

    xorl    %eax, %eax
.Lfe_zero:
    cmpl    $10, %eax
    jge     .Lfe_count
    movl    $0, (%rsp,%rax,4)
    incl    %eax
    jmp     .Lfe_zero

.Lfe_count:
    xorl    %ecx, %ecx
.Lfe_count_loop:
    cmpl    %esi, %ecx
    jge     .Lfe_try
    movl    (%rdi,%rcx,4), %eax
    incl    (%rsp,%rax,4)
    incl    %ecx
    jmp     .Lfe_count_loop

.Lfe_try:
    xorl    %r9d, %r9d              # 结果个数
    movl    $100, %ecx              # 枚举 100..999
.Lfe_try_loop:
    cmpl    $999, %ecx
    jg      .Lfe_done
    testb   $1, %cl                 # 只考虑偶数
    jnz     .Lfe_next
    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $100, %edi
    divl    %edi                    # eax = 百位, edx = 后两位
    movl    %eax, %esi              # 百位
    movl    %edx, %eax
    xorl    %edx, %edx
    movl    $10, %edi
    divl    %edi                    # eax = 十位, edx = 个位
    movl    %eax, %r11d             # 十位

    movl    (%rsp,%rsi,4), %edi
    testl   %edi, %edi
    jz      .Lfe_next
    decl    (%rsp,%rsi,4)

    movl    (%rsp,%r11,4), %edi
    testl   %edi, %edi
    jz      .Lfe_restore_h
    decl    (%rsp,%r11,4)

    movl    %edx, %edi              # 个位
    movl    (%rsp,%rdi,4), %eax
    testl   %eax, %eax
    jz      .Lfe_restore_ht
    decl    (%rsp,%rdi,4)

    movl    %ecx, (%r8,%r9,4)
    incl    %r9d

    incl    (%rsp,%rdi,4)           # 恢复个位计数
.Lfe_restore_ht:
    incl    (%rsp,%r11,4)           # 恢复十位计数
.Lfe_restore_h:
    incl    (%rsp,%rsi,4)           # 恢复百位计数
.Lfe_next:
    incl    %ecx
    jmp     .Lfe_try_loop

.Lfe_done:
    movl    %r9d, (%r10)
    movq    %r8, %rax
    addq    $40, %rsp
    ret
    .size   findEvenNumbers, .-findEvenNumbers

    .bss
    .align  4
even_numbers_buffer:
    .zero   4000

    .section .note.GNU-stack,"",@progbits