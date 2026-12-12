# LeetCode 841. Keys and Rooms
# int canVisitAllRooms(int **rooms, int roomsSize, int *roomsColSize)
#
# 从 0 号房间 DFS，用栈模拟，最后看访问数是否等于房间数。
#
# System V AMD64 ABI: rdi = rooms, esi = roomsSize, rdx = roomsColSize

    .text
    .globl  canVisitAllRooms
    .type   canVisitAllRooms, @function
canVisitAllRooms:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d
    movq    %rdx, %r13

    leaq    vis(%rip), %rdi
    xorl    %eax, %eax
    movl    $1000, %ecx
    cld
    rep stosb

    movb    $1, vis(%rip)
    leaq    stk(%rip), %r14
    movl    $0, (%r14)
    movl    $1, %r15d               # sp
    movl    $1, %ebp                # 访问数
.Lkv_pop:
    testl   %r15d, %r15d
    jz      .Lkv_done
    decl    %r15d
    movslq  %r15d, %rax
    movl    (%r14,%rax,4), %eax
    movl    %eax, stk(%rip)
    movslq  %eax, %rdx
    movl    (%r13,%rdx,4), %r8d
    movq    (%rbx,%rdx,8), %rsi
    xorl    %ecx, %ecx
.Lkv_key:
    cmpl    %r8d, %ecx
    jge     .Lkv_pop
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %edx
    leaq    vis(%rip), %r9
    movslq  %edx, %rdx
    cmpb    $0, (%r9,%rdx)
    jne     .Lkv_kn
    movb    $1, (%r9,%rdx)
    movslq  %r15d, %rax
    movl    %edx, (%r14,%rax,4)
    incl    %r15d
    incl    %ebp
.Lkv_kn:
    incl    %ecx
    jmp     .Lkv_key
.Lkv_done:
    xorl    %eax, %eax
    cmpl    %r12d, %ebp
    jne     .Lkv_out
    movl    $1, %eax
.Lkv_out:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   canVisitAllRooms, .-canVisitAllRooms

    .bss
    .align  4
vis:
    .zero   1000
stk:
    .zero   4000

    .section .note.GNU-stack,"",@progbits
