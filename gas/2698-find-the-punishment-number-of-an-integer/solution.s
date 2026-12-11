# LeetCode 2698. Find the Punishment Number of an Integer
# int punishmentNumber(int n)
# 对每个 i，把 i*i 的十进制串切分成若干段，判断是否存在切分使各段和为 i。
# 回溯枚举切分点，数字为正可提前剪枝。
#
# System V AMD64 ABI: edi = n，返回值 eax

    .text
    .globl  punishmentNumber
    .type   punishmentNumber, @function
punishmentNumber:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movl    %edi, %r12d             # n
    xorl    %r13d, %r13d            # 答案
    movl    $1, %ebx

.Lpn_loop:
    cmpl    %r12d, %ebx
    jg      .Lpn_done

    movl    %ebx, %eax
    imull   %eax, %eax              # i*i
    movl    %eax, %r14d

    # 转十进制并反转
    leaq    pn_buf(%rip), %rdi
    xorl    %ecx, %ecx
    movl    %r14d, %eax
    movl    $10, %r8d
.Lpn_digits:
    xorl    %edx, %edx
    divl    %r8d
    addb    $48, %dl                # '0'
    movb    %dl, (%rdi,%rcx)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lpn_digits

    xorl    %edx, %edx
    movl    %ecx, %esi
    decl    %esi
.Lpn_reverse:
    cmpl    %esi, %edx
    jge     .Lpn_reverse_done
    movzbl  (%rdi,%rdx), %eax
    movzbl  (%rdi,%rsi), %r9d
    movb    %r9b, (%rdi,%rdx)
    movb    %al, (%rdi,%rsi)
    incl    %edx
    decl    %esi
    jmp     .Lpn_reverse

.Lpn_reverse_done:
    movl    %ecx, %edx              # len
    xorl    %esi, %esi              # pos = 0
    movl    %ebx, %ecx              # target = i
    xorl    %r8d, %r8d              # cur = 0
    call    .Lpn_dfs
    testl   %eax, %eax
    jz      .Lpn_next
    addl    %r14d, %r13d

.Lpn_next:
    incl    %ebx
    jmp     .Lpn_loop

.Lpn_done:
    movl    %r13d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   punishmentNumber, .-punishmentNumber

# int pn_dfs(const char *s, int pos, int len, long long target, long long cur)
# rdi = s, esi = pos, edx = len, rcx = target, r8 = cur
.Lpn_dfs:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    movq    %rdi, %rbx
    movl    %esi, %ebp
    movl    %edx, %r12d
    movq    %rcx, %r13
    movq    %r8, %r14

    cmpl    %r12d, %ebp
    jl      .Lpn_recurse

    xorl    %eax, %eax
    cmpq    %r13, %r14
    sete    %al
    jmp     .Lpn_ret

.Lpn_recurse:
    movq    $0, (%rsp)              # 当前段数值
    leal    1(%rbp), %r15d          # 段终点（开区间）
.Lpn_loop_dfs:
    cmpl    %r12d, %r15d
    jg      .Lpn_fail

    movq    (%rsp), %rax
    imulq   $10, %rax, %rax
    movzbl  -1(%rbx,%r15), %edx
    subl    $48, %edx               # '0'
    addq    %rdx, %rax
    movq    %rax, (%rsp)

    addq    %r14, %rax              # cur + 本段
    cmpq    %r13, %rax
    jg      .Lpn_fail               # 继续加长只会更大

    movq    %rbx, %rdi
    movl    %r15d, %esi
    movl    %r12d, %edx
    movq    %r13, %rcx
    movq    %rax, %r8
    call    .Lpn_dfs
    testl   %eax, %eax
    jnz     .Lpn_success

    incl    %r15d
    jmp     .Lpn_loop_dfs

.Lpn_success:
    movl    $1, %eax
    jmp     .Lpn_ret
.Lpn_fail:
    xorl    %eax, %eax
.Lpn_ret:
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  1
pn_buf:
    .zero   16

    .section .note.GNU-stack,"",@progbits