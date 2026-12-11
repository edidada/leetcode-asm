# LeetCode 2332. The Latest Time to Catch a Bus
# int latestTimeCatchTheBus(int *buses, int busesSize,
#                           int *passengers, int passengersSize, int capacity)
# 先把公交车和乘客按时间排序，再依次模拟每辆车载客。
# 最后一辆车若还有空位，就从末班车发车时刻向前找没有被乘客占用的时刻；
# 若已满，则从最后上车的乘客时刻向前找。
#
# System V AMD64 ABI: rdi = buses, esi = busesSize, rdx = passengers,
#                     ecx = passengersSize, r8d = capacity

    .text
    .globl  latestTimeCatchTheBus
    .type   latestTimeCatchTheBus, @function
latestTimeCatchTheBus:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12              # buses
    movl    %esi, %r13d             # busesSize
    movq    %rdx, %r14              # passengers
    movl    %ecx, %r15d             # passengersSize
    movl    %r8d, %ebx              # capacity

    movq    %r12, %rdi
    xorl    %esi, %esi
    leal    -1(%r13), %edx
    call    .Lsort_int

    movq    %r14, %rdi
    xorl    %esi, %esi
    leal    -1(%r15), %edx
    call    .Lsort_int

    xorl    %r9d, %r9d              # passenger index
    xorl    %r10d, %r10d            # seats left on the last bus
    xorl    %ecx, %ecx              # bus index
.Lltb_bus_loop:
    cmpl    %r13d, %ecx
    jge     .Lltb_sim_done
    movl    %ebx, %r10d             # reset capacity
    movl    (%r12,%rcx,4), %r11d    # departure time
.Lltb_board:
    testl   %r10d, %r10d
    jle     .Lltb_next_bus
    cmpl    %r15d, %r9d
    jge     .Lltb_next_bus
    movl    (%r14,%r9,4), %eax
    cmpl    %r11d, %eax
    jg      .Lltb_next_bus
    decl    %r10d
    incl    %r9d
    jmp     .Lltb_board
.Lltb_next_bus:
    incl    %ecx
    jmp     .Lltb_bus_loop
.Lltb_sim_done:
    decl    %r9d                    # last seated passenger index
    movl    -4(%r12,%r13,4), %eax   # last bus departure time
    testl   %r10d, %r10d
    jg      .Lltb_walk
    movl    (%r14,%r9,4), %eax      # last passenger on the last bus
.Lltb_walk:
    cmpl    $0, %r9d
    jl      .Lltb_done
    cmpl    (%r14,%r9,4), %eax
    jne     .Lltb_done
    decl    %eax
    decl    %r9d
    jmp     .Lltb_walk
.Lltb_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   latestTimeCatchTheBus, .-latestTimeCatchTheBus

# void sort_int(int *arr, int lo, int hi)
# 原地快速排序（Hoare 划分，取中间元素作为枢轴）。
.Lsort_int:
    cmpl    %edx, %esi
    jge     .Lsi_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %esi, %r12d             # lo
    movl    %edx, %r13d             # hi
    movl    %esi, %eax
    addl    %edx, %eax
    sarl    $1, %eax
    movl    (%rdi,%rax,4), %r14d    # pivot
    movl    %esi, %ebx              # i
    movl    %edx, %r8d              # j
.Lsi_part:
    cmpl    %r8d, %ebx
    jg      .Lsi_split
.Lsi_l1:
    cmpl    %r14d, (%rdi,%rbx,4)
    jge     .Lsi_l2
    incl    %ebx
    jmp     .Lsi_l1
.Lsi_l2:
    cmpl    %r14d, (%rdi,%r8,4)
    jle     .Lsi_l3
    decl    %r8d
    jmp     .Lsi_l2
.Lsi_l3:
    cmpl    %r8d, %ebx
    jg      .Lsi_split
    movl    (%rdi,%rbx,4), %eax
    movl    (%rdi,%r8,4), %ecx
    movl    %ecx, (%rdi,%rbx,4)
    movl    %eax, (%rdi,%r8,4)
    incl    %ebx
    decl    %r8d
    jmp     .Lsi_part
.Lsi_split:
    movl    %r8d, %r15d             # left part end
    cmpl    %r15d, %r12d
    jge     .Lsi_no_left
    movl    %r12d, %esi
    movl    %r15d, %edx
    call    .Lsort_int
.Lsi_no_left:
    cmpl    %r13d, %ebx
    jge     .Lsi_fin
    movl    %ebx, %esi
    movl    %r13d, %edx
    call    .Lsort_int
.Lsi_fin:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
.Lsi_ret:
    ret

    .section .note.GNU-stack,"",@progbits