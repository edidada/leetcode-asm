# LeetCode 2232. Minimize Result by Adding Parentheses to Expression
# char *minimizeResult(char *expression)
# 枚举左括号位置 i（0 <= i < plus）与右括号位置 j（plus < j < len）：
#   结果 = 左半数字 * (a + b) * 右半数字
# 空串按 1 处理。取最小的组合，再拼成 "左(a+b)右" 写进静态缓冲区。
#
# System V AMD64 ABI: rdi = expression, 返回值 rax

    .text
    .globl  minimizeResult
    .type   minimizeResult, @function
minimizeResult:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp               # (%rsp)=i, 4(%rsp)=j, 8(%rsp)=best_j

    movq    %rdi, %rbx              # expression
    leaq    mp_out(%rip), %r12

    # 求长度与加号的位置
    xorl    %r13d, %r13d            # len
    xorl    %r14d, %r14d            # plus
.Lmr_find:
    movzbl  (%rbx,%r13), %eax
    testb   %al, %al
    jz      .Lmr_found
    cmpb    $43, %al                # '+'
    jne     .Lmr_find_next
    movl    %r13d, %r14d
.Lmr_find_next:
    incl    %r13d
    jmp     .Lmr_find
.Lmr_found:
    movabsq $0x7fffffffffffffff, %r15   # 最小结果
    movl    $0, (%rsp)              # i = 0

.Lmr_i_loop:
    movl    (%rsp), %eax
    cmpl    %r14d, %eax
    jge     .Lmr_i_done

    movl    %r14d, %ecx
    incl    %ecx
    movl    %ecx, 4(%rsp)           # j = plus + 1

.Lmr_j_loop:
    movl    4(%rsp), %ecx
    cmpl    %r13d, %ecx
    jge     .Lmr_j_done

    # left = 数字 [0, i)，空串为 1
    movl    (%rsp), %r10d
    movq    $1, %rax
    testl   %r10d, %r10d
    jz      .Lmr_left_done
    xorl    %eax, %eax
    xorl    %edi, %edi
.Lmr_left_l:
    cmpl    %r10d, %edi
    jge     .Lmr_left_done
    movzbl  (%rbx,%rdi), %r8d
    subl    $48, %r8d               # '0'
    leaq    (%rax,%rax,4), %rax
    leaq    (%r8,%rax,2), %rax
    incl    %edi
    jmp     .Lmr_left_l
.Lmr_left_done:
    movq    %rax, %r11              # 保存 left

    # a = 数字 [i, plus)
    xorl    %ecx, %ecx
    movl    (%rsp), %edi
.Lmr_a_l:
    cmpl    %r14d, %edi
    jge     .Lmr_a_done
    movzbl  (%rbx,%rdi), %r8d
    subl    $48, %r8d
    leaq    (%rcx,%rcx,4), %rcx
    leaq    (%r8,%rcx,2), %rcx
    incl    %edi
    jmp     .Lmr_a_l
.Lmr_a_done:

    # b = 数字 (plus, j]
    xorl    %edx, %edx
    movl    %r14d, %edi
    incl    %edi
.Lmr_b_l:
    cmpl    4(%rsp), %edi
    jg      .Lmr_b_done
    movzbl  (%rbx,%rdi), %r8d
    subl    $48, %r8d
    leaq    (%rdx,%rdx,4), %rdx
    leaq    (%r8,%rdx,2), %rdx
    incl    %edi
    jmp     .Lmr_b_l
.Lmr_b_done:

    # right = 数字 (j, len)，空串为 1
    movq    $1, %rsi
    movl    4(%rsp), %edi
    incl    %edi
    cmpl    %r13d, %edi
    jge     .Lmr_r_done
    xorl    %esi, %esi
.Lmr_r_l:
    cmpl    %r13d, %edi
    jge     .Lmr_r_done
    movzbl  (%rbx,%rdi), %r8d
    subl    $48, %r8d
    leaq    (%rsi,%rsi,4), %rsi
    leaq    (%r8,%rsi,2), %rsi
    incl    %edi
    jmp     .Lmr_r_l
.Lmr_r_done:

    # value = left * (a + b) * right
    addq    %rdx, %rcx
    imulq   %r11, %rcx
    imulq   %rsi, %rcx
    cmpq    %r15, %rcx
    jae     .Lmr_next_j
    movq    %rcx, %r15
    movl    (%rsp), %ebp            # best i
    movl    4(%rsp), %eax
    movl    %eax, 8(%rsp)           # best j

.Lmr_next_j:
    incl    4(%rsp)
    jmp     .Lmr_j_loop
.Lmr_j_done:
    incl    (%rsp)
    jmp     .Lmr_i_loop

.Lmr_i_done:
    # 拼接：左半 + '(' + (i..plus) + '+' + (plus+1..j) + ')' + 右半
    xorl    %edx, %edx              # 输出下标
    xorl    %esi, %esi              # 源下标
.Lmr_copy_left:
    cmpl    %ebp, %esi
    jge     .Lmr_copy_left_done
    movzbl  (%rbx,%rsi), %eax
    movb    %al, (%r12,%rdx)
    incl    %esi
    incl    %edx
    jmp     .Lmr_copy_left
.Lmr_copy_left_done:
    movb    $40, (%r12,%rdx)        # '('
    incl    %edx
.Lmr_copy_mid:
    cmpl    %r14d, %esi
    jge     .Lmr_copy_mid_done
    movzbl  (%rbx,%rsi), %eax
    movb    %al, (%r12,%rdx)
    incl    %esi
    incl    %edx
    jmp     .Lmr_copy_mid
.Lmr_copy_mid_done:
    movzbl  (%rbx,%r14), %eax
    movb    %al, (%r12,%rdx)        # '+'
    incl    %edx
    movl    %r14d, %esi
    incl    %esi
.Lmr_copy_right_in:
    cmpl    8(%rsp), %esi
    jg      .Lmr_copy_right_in_done
    movzbl  (%rbx,%rsi), %eax
    movb    %al, (%r12,%rdx)
    incl    %esi
    incl    %edx
    jmp     .Lmr_copy_right_in
.Lmr_copy_right_in_done:
    movb    $41, (%r12,%rdx)        # ')'
    incl    %edx
.Lmr_copy_tail:
    cmpl    %r13d, %esi
    jge     .Lmr_copy_tail_done
    movzbl  (%rbx,%rsi), %eax
    movb    %al, (%r12,%rdx)
    incl    %esi
    incl    %edx
    jmp     .Lmr_copy_tail
.Lmr_copy_tail_done:
    movb    $0, (%r12,%rdx)

    movq    %r12, %rax
    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimizeResult, .-minimizeResult

    .bss
    .align  1
mp_out:
    .zero   64

    .section .note.GNU-stack,"",@progbits