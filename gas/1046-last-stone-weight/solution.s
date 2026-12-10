# LeetCode 1046. Last Stone Weight
# int lastStoneWeight(int *stones, int stonesSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = stones, esi = stonesSize
# 重量不超过 1000，用计数数组每轮取两个最大值相减后放回

    .text
    .globl  lastStoneWeight
    .type   lastStoneWeight, @function
lastStoneWeight:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    leaq    ls_cnt(%rip), %rbx
    xorl    %ecx, %ecx
.Lls_clr:
    movl    $0, (%rbx,%rcx,4)
    incl    %ecx
    cmpl    $1001, %ecx
    jl      .Lls_clr
    xorl    %ecx, %ecx
.Lls_cnt:
    cmpl    %esi, %ecx
    jge     .Lls_cnt_done
    movl    (%rdi,%rcx,4), %eax
    incl    (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lls_cnt
.Lls_cnt_done:
    movl    %esi, %r12d             # 剩余石头数
.Lls_while:
    cmpl    $1, %r12d
    jle     .Lls_fin
    movq    %rbx, %rdi
    call    .Lstone_take_max
    movl    %eax, %r8d
    movq    %rbx, %rdi
    call    .Lstone_take_max
    subl    $2, %r12d
    cmpl    %eax, %r8d
    je      .Lls_while             # 两块一样重，同归于尽
    movl    %r8d, %edx
    subl    %eax, %edx
    movl    %edx, %ecx
    sarl    $31, %ecx
    xorl    %ecx, %edx
    subl    %ecx, %edx              # 取差值绝对值
    incl    (%rbx,%rdx,4)
    incl    %r12d
    jmp     .Lls_while
.Lls_fin:
    cmpl    $1, %r12d
    jne     .Lls_zero
    movl    $1000, %ecx
.Lls_find:
    cmpl    $0, (%rbx,%rcx,4)
    jne     .Lls_got
    decl    %ecx
    jmp     .Lls_find
.Lls_got:
    movl    %ecx, %eax
    jmp     .Lls_out
.Lls_zero:
    xorl    %eax, %eax
.Lls_out:
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size   lastStoneWeight, .-lastStoneWeight

# 取出当前最大重量：%rdi = 计数数组，返回 %eax
.Lstone_take_max:
    movl    $1000, %ecx
.Lstm_scan:
    cmpl    $0, (%rdi,%rcx,4)
    jne     .Lstm_hit
    decl    %ecx
    jmp     .Lstm_scan
.Lstm_hit:
    decl    (%rdi,%rcx,4)
    movl    %ecx, %eax
    ret

    .bss
    .align  4
ls_cnt:
    .zero   4004

    .section .note.GNU-stack,"",@progbits