# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1353. Maximum Number of Events That Can Be Attended
    # int maxEvents(int** events, int eventsSize, int* eventsColSize)
    #
    # 按天扫描：每天把当天开始的会议压进「按结束日最小堆」，丢掉已过期的，
    # 然后参加结束最早的一个。
    .bss
    .balign 16
hs53:
    .zero 100002 * 4
nx53:
    .zero 100002 * 4
hp53:
    .zero 100002 * 4
    .text
    .globl maxEvents
maxEvents:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    testl %r12d, %r12d
    jz .LmaxEventszero
    leaq hs53(%rip), %rdi
    movl $100002, %ecx
    movl $-1, %eax
    rep stosl
    xorl %r13d, %r13d  # i
    xorl %r14d, %r14d  # maxDay
.LmaxEventsb:
    cmpl %r12d, %r13d
    jge .LmaxEventsbd
    movq (%rbx,%r13,8), %rax
    movslq (%rax), %rcx
    movslq 4(%rax), %rdx
    leaq hs53(%rip), %rsi
    movl (%rsi,%rcx,4), %edi
    leaq nx53(%rip), %r8
    movl %edi, (%r8,%r13,4)
    movl %r13d, (%rsi,%rcx,4)
    cmpl %r14d, %edx
    jle .LmaxEventsbn
    movl %edx, %r14d
.LmaxEventsbn:
    incl %r13d
    jmp .LmaxEventsb
.LmaxEventsbd:
    leaq hp53(%rip), %r8  # 堆
    xorl %r9d, %r9d  # 堆大小
    xorl %r10d, %r10d  # 答案
    movl $1, %r11d  # day
.LmaxEventsday:
    cmpl %r14d, %r11d
    jg .LmaxEventsfin
    # 当天开始的会议入堆
    leaq hs53(%rip), %rsi
    movslq %r11d, %rax
    movl (%rsi,%rax,4), %edi
.LmaxEventsins:
    cmpl $-1, %edi
    je .LmaxEventsinsd
    movq (%rbx,%rdi,8), %rax
    movl 4(%rax), %ecx  # end
    # 上浮
    movl %r9d, %edx
    incl %r9d
.LmaxEventsip:
    testl %edx, %edx
    jz .LmaxEventsipd
    movl %edx, %esi
    decl %esi
    shrl $1, %esi
    cmpl %ecx, (%r8,%rsi,4)
    jle .LmaxEventsipd
    movl (%r8,%rsi,4), %eax
    movl %eax, (%r8,%rdx,4)
    movl %esi, %edx
    jmp .LmaxEventsip
.LmaxEventsipd:
    movl %ecx, (%r8,%rdx,4)
    leaq nx53(%rip), %rsi
    movslq %edi, %rax
    movl (%rsi,%rax,4), %edi
    jmp .LmaxEventsins
.LmaxEventsinsd:
    # 丢掉过期
.LmaxEventsexp:
    testl %r9d, %r9d
    jz .LmaxEventsexpd
    cmpl %r11d, (%r8)
    jge .LmaxEventsexpd
    # 弹出堆顶
    decl %r9d
    movl (%r8,%r9,4), %ecx
    xorl %edx, %edx
.LmaxEventssd:
    leal (%rdx,%rdx,1), %esi
    incl %esi
    cmpl %r9d, %esi
    jge .LmaxEventssdd
    movl %esi, %edi
    incl %edi
    cmpl %r9d, %edi
    jge .LmaxEventssdc
    movl (%r8,%rdi,4), %eax
    cmpl (%r8,%rsi,4), %eax
    jge .LmaxEventssdc
    movl %edi, %esi
.LmaxEventssdc:
    cmpl %ecx, (%r8,%rsi,4)
    jge .LmaxEventssdd
    movl (%r8,%rsi,4), %eax
    movl %eax, (%r8,%rdx,4)
    movl %esi, %edx
    jmp .LmaxEventssd
.LmaxEventssdd:
    movl %ecx, (%r8,%rdx,4)
    jmp .LmaxEventsexp
.LmaxEventsexpd:
    testl %r9d, %r9d
    jz .LmaxEventsdn
    # 参加一个
    decl %r9d
    movl (%r8,%r9,4), %ecx
    xorl %edx, %edx
.LmaxEventssd2:
    leal (%rdx,%rdx,1), %esi
    incl %esi
    cmpl %r9d, %esi
    jge .LmaxEventssd2d
    movl %esi, %edi
    incl %edi
    cmpl %r9d, %edi
    jge .LmaxEventssd2c
    movl (%r8,%rdi,4), %eax
    cmpl (%r8,%rsi,4), %eax
    jge .LmaxEventssd2c
    movl %edi, %esi
.LmaxEventssd2c:
    cmpl %ecx, (%r8,%rsi,4)
    jge .LmaxEventssd2d
    movl (%r8,%rsi,4), %eax
    movl %eax, (%r8,%rdx,4)
    movl %esi, %edx
    jmp .LmaxEventssd2
.LmaxEventssd2d:
    movl %ecx, (%r8,%rdx,4)
    incl %r10d
.LmaxEventsdn:
    incl %r11d
    jmp .LmaxEventsday
.LmaxEventsfin:
    movl %r10d, %eax
    jmp .LmaxEventsret
.LmaxEventszero:
    xorl %eax, %eax
.LmaxEventsret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

