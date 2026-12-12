# LeetCode 3169. Count Days Without Meetings
# int countDays(int days, int **meetings, int meetingsSize, int *meetingsColSize)
# 把每个会议打包成 (start << 32 | end) 并升序排序，然后合并区间，
# 累加相邻区间之间的空白天数，最后补上末尾到 days 的空白天数。
#
# System V AMD64 ABI: edi = days, rsi = meetings, edx = meetingsSize,
#                     rcx = meetingsColSize

    .text
    .globl  countDays
    .type   countDays, @function
countDays:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp
    movl    %edi, %r12d
    movl    %edx, %r13d
    leaq    cd_k(%rip), %rbx
    xorl    %ecx, %ecx
.Lcd_cp:
    cmpl    %r13d, %ecx
    jge     .Lcd_cpd
    movslq  %ecx, %rax
    movq    (%rsi,%rax,8), %rax
    movl    (%rax), %edx
    movl    4(%rax), %r8d
    movl    %edx, %eax
    shlq    $32, %rax
    movl    %r8d, %r9d
    orq     %r9, %rax
    movslq  %ecx, %rdx
    movq    %rax, (%rbx,%rdx,8)
    incl    %ecx
    jmp     .Lcd_cp
.Lcd_cpd:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    call    .Lsort_u64
    movl    $1, %r8d                # 当前已覆盖到的一天（1 起）
    xorl    %r9d, %r9d              # 空白天数
    xorl    %ecx, %ecx
.Lcd_lp:
    cmpl    %r13d, %ecx
    jge     .Lcd_lpd
    movslq  %ecx, %rax
    movq    (%rbx,%rax,8), %rdx
    movq    %rdx, %r10
    shrq    $32, %r10               # start
    movl    %edx, %r11d             # end
    cmpq    %r8, %r10
    jle     .Lcd_nogap
    addq    %r10, %r9
    subq    %r8, %r9
.Lcd_nogap:
    incq    %r11
    cmpq    %r8, %r11
    jle     .Lcd_nxt
    movq    %r11, %r8
.Lcd_nxt:
    incl    %ecx
    jmp     .Lcd_lp
.Lcd_lpd:
    movslq  %r12d, %r12
    cmpq    %r12, %r8
    jg      .Lcd_fin
    addq    %r12, %r9
    subq    %r8, %r9
    incq    %r9
.Lcd_fin:
    movq    %r9, %rax
    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countDays, .-countDays

# ---- 内部排序：uint64 升序（堆排序），rdi = 数组，esi = 长度 ----
.Lsort_u64:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %r12d, %r13d
    sarl    $1, %r13d
.Lsu_build:
    decl    %r13d
    js      .Lsu_bd
    movl    %r13d, %r14d
    movl    %r12d, %r15d
    call    .Lsu_sift
    jmp     .Lsu_build
.Lsu_bd:
    movl    %r12d, %r13d
    decl    %r13d
.Lsu_sort:
    cmpl    $0, %r13d
    jle     .Lsu_done
    movslq  %r13d, %rax
    movq    (%rbx), %rcx
    movq    (%rbx,%rax,8), %rdx
    movq    %rdx, (%rbx)
    movq    %rcx, (%rbx,%rax,8)
    movl    $0, %r14d
    movl    %r13d, %r15d
    call    .Lsu_sift
    decl    %r13d
    jmp     .Lsu_sort
.Lsu_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lsu_sift:
    movl    %r14d, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %r15d, %eax
    jge     .Lsu_sret
    movl    %eax, %r8d
    leal    1(%rax), %ecx
    cmpl    %r15d, %ecx
    jge     .Lsu_noc
    movslq  %eax, %rdx
    movq    (%rbx,%rdx,8), %r9
    movslq  %ecx, %rdx
    movq    (%rbx,%rdx,8), %r10
    cmpq    %r9, %r10
    jbe     .Lsu_noc
    movl    %ecx, %r8d
.Lsu_noc:
    movslq  %r14d, %rdx
    movq    (%rbx,%rdx,8), %r9
    movslq  %r8d, %rdx
    movq    (%rbx,%rdx,8), %r10
    cmpq    %r9, %r10
    jbe     .Lsu_sret
    movslq  %r14d, %rdx
    movq    (%rbx,%rdx,8), %rcx
    movq    %r10, (%rbx,%rdx,8)
    movslq  %r8d, %rdx
    movq    %rcx, (%rbx,%rdx,8)
    movl    %r8d, %r14d
    jmp     .Lsu_sift
.Lsu_sret:
    ret

    .bss
    .align  8
cd_k:
    .zero   800040

    .section .note.GNU-stack,"",@progbits