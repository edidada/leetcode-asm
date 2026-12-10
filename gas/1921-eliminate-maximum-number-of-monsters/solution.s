# LeetCode 1921. Eliminate Maximum Number of Monsters
# int eliminateMaximum(int *dist, int distSize, int *speed, int speedSize)
# 每只怪到达城市的时间为 ceil(dist / speed)。排序后第 i 只怪最迟要在
# 第 i 分钟被消灭，若 arrival[i] 不大于 i 则来不及，返回 i。
#
# System V AMD64 ABI: rdi = dist, esi = distSize, rdx = speed, ecx = speedSize

    .text
    .globl  eliminateMaximum
    .type   eliminateMaximum, @function
eliminateMaximum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rdi, %rbx              # dist（原地改为到达时间）
    movl    %esi, %r12d             # n
    movq    %rdx, %r13              # speed
    cmpl    $1, %r12d
    jl      .Lem_zero

    # arrival[i] = ceil(dist[i] / speed[i])
    xorl    %ecx, %ecx
.Lem_calc:
    cmpl    %r12d, %ecx
    jge     .Lem_sort
    movl    (%rbx,%rcx,4), %eax
    movl    (%r13,%rcx,4), %edx
    addl    %edx, %eax
    decl    %eax
    xorl    %edx, %edx
    movl    (%r13,%rcx,4), %r8d
    divl    %r8d
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lem_calc

.Lem_sort:
    # 堆排序（升序）
    cmpl    $2, %r12d
    jl      .Lem_scan_start
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lem_build:
    cmpl    $0, %r13d
    jl      .Lem_build_done
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift_down
    decl    %r13d
    jmp     .Lem_build
.Lem_build_done:
    movl    %r12d, %r13d
    decl    %r13d
.Lem_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift_down
    decl    %r13d
    jnz     .Lem_extract

    # 依次检查是否来得及
.Lem_scan_start:
    xorl    %ecx, %ecx
.Lem_scan:
    cmpl    %r12d, %ecx
    jge     .Lem_all
    movslq  (%rbx,%rcx,4), %rax
    cmpq    %rcx, %rax
    jle     .Lem_stop
    incl    %ecx
    jmp     .Lem_scan
.Lem_stop:
    movl    %ecx, %eax
    jmp     .Lem_done
.Lem_all:
    movl    %r12d, %eax
    jmp     .Lem_done
.Lem_zero:
    xorl    %eax, %eax
.Lem_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   eliminateMaximum, .-eliminateMaximum

# void sift_down(int *a, int start, int end)
# 维护大顶堆，end 为开区间；rdi = a, esi = start, edx = end
.Lsift_down:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lsd_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lsd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lsd_no_right
    movl    %r9d, %ecx
.Lsd_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lsd_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .section .note.GNU-stack,"",@progbits