# LeetCode 2243. Calculate Digit Sum of a String
# char *digitSum(char *s, int k)
# 反复把字符串按每 k 个字符分组，对每组数字求和并把各组的和按顺序
# 拼接成新字符串，直到长度不超过 k。使用两个静态缓冲区轮换。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 rax

    .text
    .globl  digitSum
    .type   digitSum, @function
digitSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r15
    subq    $64, %rsp               # 十进制数字临时区

    movl    %esi, %r15d             # k
    leaq    digit_sum_buffer_a(%rip), %r8   # 当前字符串
    leaq    digit_sum_buffer_b(%rip), %r9   # 下一轮字符串

    xorl    %ecx, %ecx              # 复制输入
.Lds_copy:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lds_copied
    movb    %al, (%r8,%rcx)
    incl    %ecx
    jmp     .Lds_copy
.Lds_copied:
    movb    $0, (%r8,%rcx)
    movl    %ecx, %r12d             # 当前长度
    movl    $10, %esi               # 除法常量

.Lds_loop:
    cmpl    %r15d, %r12d
    jle     .Lds_finish
    xorl    %r13d, %r13d            # 新字符串长度
    xorl    %ebx, %ebx              # 输入下标

.Lds_group:
    cmpl    %r12d, %ebx
    jge     .Lds_group_done
    leal    (%rbx,%r15), %eax       # 组结束位置 = min(i + k, len)
    cmpl    %r12d, %eax
    jle     .Lds_have_end
    movl    %r12d, %eax
.Lds_have_end:
    movl    %eax, %r10d
    xorl    %ecx, %ecx              # 组内数字和
.Lds_sum_loop:
    cmpl    %r10d, %ebx
    jge     .Lds_emit
    movzbl  (%r8,%rbx), %eax
    subl    $48, %eax               # '0'
    addl    %eax, %ecx
    incl    %ebx
    jmp     .Lds_sum_loop

.Lds_emit:
    movl    %ecx, %eax              # 和的十进制各位
    xorl    %r11d, %r11d
    testl   %eax, %eax
    jnz     .Lds_convert
    movb    $48, (%rsp)             # '0'
    movl    $1, %r11d
    jmp     .Lds_write_rev
.Lds_convert:
    xorl    %edx, %edx
    divl    %esi
    addl    $48, %edx
    movb    %dl, (%rsp,%r11)
    incl    %r11d
    testl   %eax, %eax
    jnz     .Lds_convert
.Lds_write_rev:
    decl    %r11d                   # 从最高位写回字符串
.Lds_write_loop:
    movb    (%rsp,%r11), %al
    movb    %al, (%r9,%r13)
    incl    %r13d
    decl    %r11d
    jns     .Lds_write_loop
    jmp     .Lds_group

.Lds_group_done:
    movl    %r13d, %r12d
    xchgq   %r9, %r8                # 交换两个缓冲区
    jmp     .Lds_loop

.Lds_finish:
    movb    $0, (%r8,%r12)
    movq    %r8, %rax
    addq    $64, %rsp
    popq    %r15
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   digitSum, .-digitSum

    .bss
digit_sum_buffer_a:
    .zero   256
digit_sum_buffer_b:
    .zero   256

    .section .note.GNU-stack,"",@progbits