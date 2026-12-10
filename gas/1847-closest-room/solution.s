# LeetCode 1847. Closest Room
# int *closestRoom(int **rooms, int roomsSize, int *roomsColSize,
#                  int **queries, int queriesSize, int *queriesColSize,
#                  int *returnSize)
# 房间按面积排序、查询按最小面积排序，离线处理：面积阈值下降时不断把
# 满足条件的房间 id 插入一个有序数组，再二分查找最接近 preferred 的 id。
# 返回静态数组。
#
# System V AMD64 ABI: rdi = rooms, esi = roomsSize, rdx = roomsColSize,
#                     rcx = queries, r8 = queriesSize, r9 = queriesColSize,
#                     8(%rsp) = returnSize

    .text
    .globl  closestRoom
    .type   closestRoom, @function
closestRoom:
    movq    8(%rsp), %rax
    movl    %r8d, (%rax)
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $48, %rsp
    movq    %rdi, %r12              # rooms
    movl    %esi, %r13d             # roomsSize
    movq    %rcx, %r14              # queries
    movl    %r8d, %r15d             # queriesSize

    leaq    room_keys(%rip), %rax
    movq    %rax, 16(%rsp)
    leaq    query_keys(%rip), %rax
    movq    %rax, 24(%rsp)

    # room key = (size << 32) | id
    xorl    %ecx, %ecx
.Lcr_rb:
    cmpl    %r13d, %ecx
    jge     .Lcr_rb_done
    movq    (%r12,%rcx,8), %rax
    movl    4(%rax), %edx           # size
    movl    (%rax), %r8d            # id
    movq    %rdx, %rax
    shlq    $32, %rax
    orq     %r8, %rax
    movq    16(%rsp), %rdi
    movq    %rax, (%rdi,%rcx,8)
    incl    %ecx
    jmp     .Lcr_rb
.Lcr_rb_done:
    movq    16(%rsp), %rdi
    movl    %r13d, %esi
    call    .Lheap_sort_i64

    # query key = (minSize << 32) | queryIndex
    xorl    %ecx, %ecx
.Lcr_qb:
    cmpl    %r15d, %ecx
    jge     .Lcr_qb_done
    movq    (%r14,%rcx,8), %rax
    movl    4(%rax), %edx           # minSize
    movq    %rdx, %rax
    shlq    $32, %rax
    orq     %rcx, %rax
    movq    24(%rsp), %rdi
    movq    %rax, (%rdi,%rcx,8)
    incl    %ecx
    jmp     .Lcr_qb
.Lcr_qb_done:
    movq    24(%rsp), %rdi
    movl    %r15d, %esi
    call    .Lheap_sort_i64

    leaq    room_ids(%rip), %rbx
    leaq    closest_ans(%rip), %rbp
    movl    $0, 12(%rsp)            # 有序 id 数组长度
    movl    %r13d, %eax
    decl    %eax
    movl    %eax, 32(%rsp)          # ri
    movl    %r15d, %eax
    decl    %eax
    movl    %eax, 36(%rsp)          # qi

.Lcr_qloop:
    movl    36(%rsp), %ecx
    testl   %ecx, %ecx
    js      .Lcr_done
    movq    24(%rsp), %rax
    movq    (%rax,%rcx,8), %rax
    movq    %rax, %rdx
    shrq    $32, %rdx
    movl    %edx, 8(%rsp)           # minSize
    movl    %eax, %eax              # queryIndex
    movl    %eax, (%rsp)
    movq    (%r14,%rax,8), %rdi
    movl    (%rdi), %eax
    movl    %eax, 4(%rsp)           # preferred

.Lcr_add:
    movl    32(%rsp), %ecx
    testl   %ecx, %ecx
    js      .Lcr_search
    movq    16(%rsp), %rax
    movq    (%rax,%rcx,8), %rax
    movq    %rax, %rdx
    shrq    $32, %rdx               # size
    cmpl    8(%rsp), %edx
    jl      .Lcr_search
    movl    %eax, %eax              # id
    movl    %eax, %edx
    movq    %rbx, %rdi
    movl    12(%rsp), %esi
    call    .Linsert_id
    movl    %eax, 12(%rsp)
    decl    32(%rsp)
    jmp     .Lcr_add

.Lcr_search:
    movl    12(%rsp), %esi          # m
    xorl    %eax, %eax              # lo
    movl    %esi, %ecx              # hi
    movl    4(%rsp), %edx           # preferred
.Lcr_lb:
    cmpl    %ecx, %eax
    jge     .Lcr_pos
    leal    (%rax,%rcx), %r8d
    shrl    $1, %r8d
    cmpl    %edx, (%rbx,%r8,4)
    jl      .Lcr_lb_right
    movl    %r8d, %ecx
    jmp     .Lcr_lb
.Lcr_lb_right:
    leal    1(%r8), %eax
    jmp     .Lcr_lb

.Lcr_pos:
    movl    $-1, %r8d               # best
    cmpl    %esi, %eax
    jge     .Lcr_no_upper
    movl    (%rbx,%rax,4), %r8d
.Lcr_no_upper:
    testl   %eax, %eax
    jle     .Lcr_store
    movl    -4(%rbx,%rax,4), %r9d   # 小于 preferred 的最大 id
    cmpl    $-1, %r8d
    je      .Lcr_take_lower
    movl    %edx, %r10d
    subl    %r9d, %r10d             # preferred - lower
    movl    %r8d, %r11d
    subl    %edx, %r11d             # upper - preferred
    cmpl    %r11d, %r10d
    jle     .Lcr_take_lower         # 距离相等时取较小 id
    jmp     .Lcr_store
.Lcr_take_lower:
    movl    %r9d, %r8d

.Lcr_store:
    movl    (%rsp), %ecx
    movl    %r8d, (%rbp,%rcx,4)
    decl    36(%rsp)
    jmp     .Lcr_qloop

.Lcr_done:
    movq    %rbp, %rax
    addq    $48, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   closestRoom, .-closestRoom

# int insert_id(int *ids, int m, int id)  返回插入后的长度
.Linsert_id:
    xorl    %eax, %eax              # lo
    movl    %esi, %ecx              # hi
.Lii_lb:
    cmpl    %ecx, %eax
    jge     .Lii_pos
    leal    (%rax,%rcx), %r8d
    shrl    $1, %r8d
    cmpl    %edx, (%rdi,%r8,4)
    jl      .Lii_right
    movl    %r8d, %ecx
    jmp     .Lii_lb
.Lii_right:
    leal    1(%r8), %eax
    jmp     .Lii_lb
.Lii_pos:
    movl    %esi, %ecx
.Lii_shift:
    cmpl    %eax, %ecx
    jle     .Lii_store
    movl    -4(%rdi,%rcx,4), %r8d
    movl    %r8d, (%rdi,%rcx,4)
    decl    %ecx
    jmp     .Lii_shift
.Lii_store:
    movl    %edx, (%rdi,%rax,4)
    incl    %esi
    movl    %esi, %eax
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
room_keys:
    .zero   800000
query_keys:
    .zero   800000
    .align  4
room_ids:
    .zero   400000
closest_ans:
    .zero   400000

    .section .note.GNU-stack,"",@progbits