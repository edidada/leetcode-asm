# LeetCode 1942. The Number of the Smallest Unoccupied Chair
# int smallestChair(int **times, int timesSize, int *timesColSize,
#                   int targetFriend)
# 按到达时间顺序安排朋友。chair_leave[c] 记录椅子 c 的占用者离开时间，
# 若不大于当前到达时间则视为空闲。每次选择编号最小且空闲的椅子。
#
# System V AMD64 ABI:
#   rdi = times, esi = timesSize, rdx = timesColSize, ecx = targetFriend

    .text
    .globl  smallestChair
    .type   smallestChair, @function
smallestChair:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # times
    movl    %esi, %r12d             # n
    movl    %ecx, %r13d             # targetFriend

    leaq    ord(%rip), %r14
    leaq    chair_leave(%rip), %r15
    xorl    %ecx, %ecx
.Lsc_init:
    cmpl    %r12d, %ecx
    jge     .Lsc_sort
    movl    %ecx, (%r14,%rcx,4)
    movl    $0, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lsc_init

    # 按到达时间对朋友下标做插入排序
.Lsc_sort:
    movl    $1, %r8d
.Lsc_outer:
    cmpl    %r12d, %r8d
    jge     .Lsc_seat
    movl    (%r14,%r8,4), %r9d      # key
    movq    (%rbx,%r9,8), %r10
    movl    (%r10), %r10d           # key 到达时间
    leaq    -1(%r8), %r11           # j
.Lsc_shift:
    testl   %r11d, %r11d
    js      .Lsc_place
    movl    (%r14,%r11,4), %eax
    movq    (%rbx,%rax,8), %rdx
    movl    (%rdx), %edx
    cmpl    %r10d, %edx
    jle     .Lsc_place
    movl    (%r14,%r11,4), %eax
    movl    %eax, 4(%r14,%r11,4)
    decq    %r11
    jmp     .Lsc_shift
.Lsc_place:
    movl    %r9d, 4(%r14,%r11,4)
    incl    %r8d
    jmp     .Lsc_outer

.Lsc_seat:
    xorl    %r8d, %r8d              # 已安排的朋友序号
.Lsc_seat_loop:
    cmpl    %r12d, %r8d
    jge     .Lsc_not_found
    movl    (%r14,%r8,4), %r9d      # 朋友下标
    movq    (%rbx,%r9,8), %r10
    movl    (%r10), %r11d           # 到达时间
    movl    4(%r10), %r10d          # 离开时间

    xorl    %ecx, %ecx
.Lsc_chair_loop:
    movl    (%r15,%rcx,4), %eax
    cmpl    %r11d, %eax
    jle     .Lsc_chair_found
    incl    %ecx
    jmp     .Lsc_chair_loop

.Lsc_chair_found:
    cmpl    %r13d, %r9d
    je      .Lsc_found
    movl    %r10d, (%r15,%rcx,4)
    incl    %r8d
    jmp     .Lsc_seat_loop

.Lsc_found:
    movl    %ecx, %eax
    jmp     .Lsc_done
.Lsc_not_found:
    movl    $-1, %eax
.Lsc_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   smallestChair, .-smallestChair

    .bss
    .align  4
ord:
    .zero   80000
chair_leave:
    .zero   80000

    .section .note.GNU-stack,"",@progbits