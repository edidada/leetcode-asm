# LeetCode 1834. Single-Threaded CPU
# int *getOrder(int **tasks, int tasksSize, int *tasksColSize, int *returnSize)
# 先按入队时间排序任务；用按 (处理时间, 原下标) 排序的小根堆模拟 CPU。
# 时间推进时把已到达的任务入堆，取出堆顶执行。返回静态数组。
#
# System V AMD64 ABI: rdi = tasks, esi = tasksSize, rdx = tasksColSize,
#                     rcx = returnSize

    .text
    .globl  getOrder
    .type   getOrder, @function
getOrder:
    movl    %esi, (%rcx)
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r15
    subq    $32, %rsp
    movq    %rdi, %r12              # tasks
    movl    %esi, %r13d             # n
    leaq    cpu_sorted(%rip), %r15

    # key = (enqueueTime << 32) | index
    xorl    %ecx, %ecx
.Lgo_build:
    cmpl    %r13d, %ecx
    jge     .Lgo_sorted
    movq    (%r12,%rcx,8), %rax
    movl    (%rax), %edx            # enqueue
    movq    %rdx, %rax
    shlq    $32, %rax
    orq     %rcx, %rax
    movq    %rax, (%r15,%rcx,8)
    incl    %ecx
    jmp     .Lgo_build

.Lgo_sorted:
    movq    %r15, %rdi
    movl    %r13d, %esi
    call    .Lheap_sort_i64

    leaq    cpu_heap(%rip), %rbx
    leaq    cpu_order(%rip), %rbp
    movl    $0, (%rsp)              # si：排序后位置
    movl    $0, 8(%rsp)             # hc：堆大小
    movl    $0, 16(%rsp)            # out：答案数量
    movq    $0, 24(%rsp)            # time

.Lgo_process:
    movl    16(%rsp), %eax
    cmpl    %r13d, %eax
    jge     .Lgo_done

    # 堆为空时，时间快进到下一个任务的入队时间
    cmpl    $0, 8(%rsp)
    jne     .Lgo_push_ready
    movl    (%rsp), %ecx
    cmpl    %r13d, %ecx
    jge     .Lgo_push_ready
    movq    (%r15,%rcx,8), %rax
    shrq    $32, %rax
    cmpq    24(%rsp), %rax
    jle     .Lgo_push_ready
    movq    %rax, 24(%rsp)

.Lgo_push_ready:
.Lgo_push_loop:
    movl    (%rsp), %ecx
    cmpl    %r13d, %ecx
    jge     .Lgo_pop
    movq    (%r15,%rcx,8), %rax
    movq    %rax, %rdx
    shrq    $32, %rdx               # enqueue
    cmpq    24(%rsp), %rdx
    jg      .Lgo_pop

    movl    %eax, %eax              # index
    movq    (%r12,%rax,8), %rcx
    movl    4(%rcx), %ecx           # processingTime
    movq    %rcx, %rdx
    shlq    $32, %rdx
    orq     %rax, %rdx              # key = (proc << 32) | index
    movq    %rbx, %rdi
    movl    8(%rsp), %esi
    call    .Lheap_push_i64
    movl    %eax, 8(%rsp)
    incl    (%rsp)
    jmp     .Lgo_push_loop

.Lgo_pop:
    movq    %rbx, %rdi
    movl    8(%rsp), %esi
    call    .Lheap_pop_i64
    movl    %edx, 8(%rsp)
    movl    16(%rsp), %ecx
    movl    %eax, (%rbp,%rcx,4)
    incl    16(%rsp)
    shrq    $32, %rax               # processingTime
    addq    %rax, 24(%rsp)
    jmp     .Lgo_process

.Lgo_done:
    movq    %rbp, %rax
    addq    $32, %rsp
    popq    %r15
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   getOrder, .-getOrder

# int heap_push_i64(long *heap, int count, long value)  返回新大小
.Lheap_push_i64:
    movl    %esi, %eax
    movq    %rdx, (%rdi,%rax,8)
.Lhp_bubble:
    testl   %eax, %eax
    jz      .Lhp_done
    movl    %eax, %ecx
    decl    %ecx
    shrl    $1, %ecx                # parent
    movq    (%rdi,%rcx,8), %r8
    cmpq    %rdx, %r8
    jle     .Lhp_done
    movq    %r8, (%rdi,%rax,8)
    movq    %rdx, (%rdi,%rcx,8)
    movl    %ecx, %eax
    jmp     .Lhp_bubble
.Lhp_done:
    leal    1(%rsi), %eax
    ret

# long heap_pop_i64(long *heap, int count)  返回值在 rax，新大小在 edx
.Lheap_pop_i64:
    movq    (%rdi), %rax
    decl    %esi
    jz      .Lhpop_done
    movq    (%rdi,%rsi,8), %r8
    movq    %r8, (%rdi)
    xorl    %ecx, %ecx
.Lhpop_loop:
    leal    1(%rcx,%rcx), %r9d
    cmpl    %esi, %r9d
    jge     .Lhpop_done
    leal    1(%r9), %r10d
    cmpl    %esi, %r10d
    jge     .Lhpop_no_right
    movq    (%rdi,%r9,8), %r11
    movq    (%rdi,%r10,8), %rdx
    cmpq    %r11, %rdx
    jge     .Lhpop_no_right
    movl    %r10d, %r9d
.Lhpop_no_right:
    movq    (%rdi,%r9,8), %r11
    cmpq    %r8, %r11
    jge     .Lhpop_done
    movq    %r11, (%rdi,%rcx,8)
    movq    %r8, (%rdi,%r9,8)
    movl    %r9d, %ecx
    jmp     .Lhpop_loop
.Lhpop_done:
    movl    %esi, %edx
    ret

# void heap_sort_i64(long *a, int n)
.Lheap_sort_i64:
    cmpl    $2, %esi
    jl      .Lhs_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lhs_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift_down_i64
    decl    %r13d
    jns     .Lhs_build
    movl    %r12d, %r13d
    decl    %r13d
.Lhs_extract:
    movq    (%rbx), %rax
    movq    (%rbx,%r13,8), %rcx
    movq    %rcx, (%rbx)
    movq    %rax, (%rbx,%r13,8)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift_down_i64
    decl    %r13d
    jnz     .Lhs_extract
    popq    %r13
    popq    %r12
    popq    %rbx
.Lhs_ret:
    ret

# void sift_down_i64(long *a, int start, int end)
.Lsift_down_i64:
    movl    %esi, %eax
    movq    (%rdi,%rax,8), %r8
.Lsd_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lsd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movq    (%rdi,%rcx,8), %r10
    movq    (%rdi,%r9,8), %r11
    cmpq    %r10, %r11
    jle     .Lsd_no_right
    movl    %r9d, %ecx
.Lsd_no_right:
    movq    (%rdi,%rcx,8), %r9
    cmpq    %r9, %r8
    jge     .Lsd_place
    movq    %r9, (%rdi,%rax,8)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_place:
    movq    %r8, (%rdi,%rax,8)
    ret

    .bss
    .align  8
cpu_sorted:
    .zero   800008
cpu_heap:
    .zero   800008
    .align  4
cpu_order:
    .zero   400000

    .section .note.GNU-stack,"",@progbits