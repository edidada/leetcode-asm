# LeetCode 752. Open the Lock
# int openLock(char **deadends, int deadendsSize, char *target)
# 把 4 位数字压成 0..9999 的状态做 BFS，起点 0000，遇到死锁状态不入队。
#
# System V AMD64 ABI: rdi = deadends, esi = deadendsSize, rdx = target

    .text
    .globl  openLock
    .type   openLock, @function
openLock:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # deadends
    movl    %esi, %r13d             # deadendsSize
    movq    %rdx, %r14              # target 字符串

    leaq    ol_dead(%rip), %rdi
    xorl    %eax, %eax
    movl    $10000, %ecx
    cld
    rep stosb
    leaq    ol_visit(%rip), %rdi
    movl    $10000, %ecx
    xorl    %eax, %eax
    rep stosb

    xorl    %ecx, %ecx
.Lol_dl:
    cmpl    %r13d, %ecx
    jge     .Lol_dlend
    movslq  %ecx, %rax
    movq    (%r12,%rax,8), %rsi
    xorl    %edx, %edx
    xorl    %r8d, %r8d
.Lol_dlchar:
    cmpl    $4, %r8d
    jge     .Lol_dlput
    imull   $10, %edx
    movzbl  (%rsi,%r8), %eax
    subl    $48, %eax               # '0'
    addl    %eax, %edx
    incl    %r8d
    jmp     .Lol_dlchar
.Lol_dlput:
    leaq    ol_dead(%rip), %rdi
    movb    $1, (%rdi,%rdx)
    incl    %ecx
    jmp     .Lol_dl
.Lol_dlend:
    xorl    %ebp, %ebp              # 目标状态
    xorl    %r8d, %r8d
.Lol_tchar:
    cmpl    $4, %r8d
    jge     .Lol_tend
    imull   $10, %ebp
    movzbl  (%r14,%r8), %eax
    subl    $48, %eax               # '0'
    addl    %eax, %ebp
    incl    %r8d
    jmp     .Lol_tchar
.Lol_tend:
    leaq    ol_dead(%rip), %rdi
    cmpb    $0, (%rdi)
    je      .Lol_start
    movl    $-1, %eax
    jmp     .Lol_out
.Lol_start:
    leaq    ol_queue(%rip), %rsi
    movl    $0, (%rsi)
    leaq    ol_visit(%rip), %rdi
    movb    $1, (%rdi)
    xorl    %r8d, %r8d              # head
    movl    $1, %r9d                # tail
    xorl    %r10d, %r10d            # 距离
.Lol_bfs:
    cmpl    %r9d, %r8d
    jge     .Lol_fail
    movl    %r9d, %r11d             # 本层结束位置
.Lol_level:
    cmpl    %r11d, %r8d
    jge     .Lol_nextlevel
    movslq  %r8d, %rax
    movl    (%rsi,%rax,4), %ebx
    incl    %r8d
    cmpl    %ebp, %ebx
    je      .Lol_found
    xorl    %ecx, %ecx              # 轮子
.Lol_wheel:
    cmpl    $4, %ecx
    jge     .Lol_level
    # p = 10^wheel, p10 = 10*p
    movl    $1, %eax
    movl    %ecx, %edi
.Lol_pw:
    testl   %edi, %edi
    jz      .Lol_pwok
    imull   $10, %eax
    decl    %edi
    jmp     .Lol_pw
.Lol_pwok:
    movl    %eax, ol_p(%rip)
    imull   $10, %eax
    movl    %eax, ol_p10(%rip)
    # high = state / p10, rest = state % p10
    movl    %ebx, %eax
    xorl    %edx, %edx
    divl    ol_p10(%rip)
    movl    %eax, ol_high(%rip)
    movl    %edx, %eax
    xorl    %edx, %edx
    divl    ol_p(%rip)
    movl    %eax, ol_digit(%rip)    # 该轮数字
    movl    %edx, ol_low(%rip)      # 轮子以下低位
    # +1
    movl    ol_digit(%rip), %eax
    incl    %eax
    cmpl    $10, %eax
    jl      .Lol_plusok
    xorl    %eax, %eax
.Lol_plusok:
    call    .Lol_build_state
    movl    %eax, %r13d
    call    .Lol_try_push
    # -1
    movl    ol_digit(%rip), %eax
    decl    %eax
    jns     .Lol_minusok
    movl    $9, %eax
.Lol_minusok:
    call    .Lol_build_state
    movl    %eax, %r13d
    call    .Lol_try_push
    incl    %ecx
    jmp     .Lol_wheel
.Lol_nextlevel:
    incl    %r10d
    jmp     .Lol_bfs
.Lol_found:
    movl    %r10d, %eax
    jmp     .Lol_out
.Lol_fail:
    movl    $-1, %eax
.Lol_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

# 由 ol_high / ol_p / ol_p10 / ol_low 与新数字 eax 组合出新状态，返回 eax
.Lol_build_state:
    movl    ol_high(%rip), %edx
    imull   ol_p10(%rip), %edx
    movl    ol_p(%rip), %edi
    imull   %edi, %eax
    addl    %eax, %edx
    addl    ol_low(%rip), %edx
    movl    %edx, %eax
    ret

# 入队：r13d = 状态；只破坏 rax/rdx/rdi
.Lol_try_push:
    leaq    ol_dead(%rip), %rdi
    cmpb    $0, (%rdi,%r13)
    jne     .Lol_tp_ret
    leaq    ol_visit(%rip), %rdi
    cmpb    $0, (%rdi,%r13)
    jne     .Lol_tp_ret
    movb    $1, (%rdi,%r13)
    movslq  %r9d, %rax
    movl    %r13d, (%rsi,%rax,4)
    incl    %r9d
.Lol_tp_ret:
    ret
    .size   openLock, .-openLock

    .bss
    .align  8
ol_dead:
    .zero   10000
ol_visit:
    .zero   10000
    .align  4
ol_queue:
    .zero   40000
ol_p:
    .zero   4
ol_p10:
    .zero   4
ol_high:
    .zero   4
ol_low:
    .zero   4
ol_digit:
    .zero   4

    .section .note.GNU-stack,"",@progbits
