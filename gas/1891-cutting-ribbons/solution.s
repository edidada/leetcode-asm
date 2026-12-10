# LeetCode 1891. Cutting Ribbons
# int maxLength(int *ribbons, int ribbonsSize, int k)
# 二分答案长度 L：统计每条丝带能切出的长度为 L 的段数，总数不小于 k 则可行。
# 在所有可行长度中取最大值；长度 1 也不可行时返回 0。
#
# System V AMD64 ABI: rdi = ribbons, esi = ribbonsSize, edx = k, 返回值 eax

    .text
    .globl  maxLength
    .type   maxLength, @function
maxLength:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d             # k

    xorl    %r8d, %r8d              # 最大丝带长度
    xorl    %ecx, %ecx
.Lml_max_loop:
    cmpl    %r13d, %ecx
    jge     .Lml_max_done
    movl    (%r12,%rcx,4), %eax
    cmpl    %r8d, %eax
    jle     .Lml_max_next
    movl    %eax, %r8d
.Lml_max_next:
    incl    %ecx
    jmp     .Lml_max_loop
.Lml_max_done:

    movl    $1, %r9d                # lo
    movl    %r8d, %r10d             # hi
    xorl    %r11d, %r11d            # ans
.Lml_bs:
    cmpl    %r10d, %r9d
    jg      .Lml_done
    leal    (%r9,%r10), %eax
    shrl    $1, %eax
    movl    %eax, %ebx              # mid

    xorl    %r15d, %r15d            # 切出的段数
    xorl    %ecx, %ecx
.Lml_count:
    cmpl    %r13d, %ecx
    jge     .Lml_count_done
    movl    (%r12,%rcx,4), %eax
    xorl    %edx, %edx
    divl    %ebx
    addq    %rax, %r15
    cmpq    %r14, %r15
    jge     .Lml_count_done
    incl    %ecx
    jmp     .Lml_count
.Lml_count_done:
    cmpq    %r14, %r15
    jl      .Lml_lower
    movl    %ebx, %r11d
    leal    1(%rbx), %r9d
    jmp     .Lml_bs
.Lml_lower:
    leal    -1(%rbx), %r10d
    jmp     .Lml_bs

.Lml_done:
    movl    %r11d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxLength, .-maxLength

    .section .note.GNU-stack,"",@progbits