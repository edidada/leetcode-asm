# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3419. Minimize the Maximum Edge Weight of Graph
    # int minMaxWeight(int n, int **edges, int edgesSize, int *edgesColSize,
    #                  int threshold)
    # 目标等价于：在反图中节点 0 能到达所有节点（原图中所有节点都能到 0）。
    # 把边按权值升序排序，二分“允许使用前多少个权值前缀（按排序下标）”，
    # 判定时只在反图里保留下标不超过 limit 的边，从 0 出发 BFS 计数。
    # 只需一条出边即可让一个节点到达 0，因此 threshold >= 1 不构成额外限制。
    #
    # System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
    #                     rcx = edgesColSize, r8d = threshold
    .bss
    .balign 8
mmg_keys:
    .zero 100005 * 8
mmg_src:
    .zero 100005 * 4
mmg_dst:
    .zero 100005 * 4
mmg_head:
    .zero 100005 * 4
mmg_next:
    .zero 100005 * 4
mmg_to:
    .zero 100005 * 4
mmg_eidx:
    .zero 100005 * 4
mmg_vis:
    .zero 100005 * 1
mmg_queue:
    .zero 100005 * 4
    .text
    .globl minMaxWeight
minMaxWeight:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movq %rsi, %r13  # edges
    movl %edx, %r14d  # m
    xorl %ebx, %ebx
.LminMaxWeightbuild:
    cmpl %r14d, %ebx
    jge .LminMaxWeightbuilt
    movq (%r13,%rbx,8), %rax
    movl (%rax), %ecx  # u
    movl 4(%rax), %edx  # v
    movl 8(%rax), %esi  # w
    leaq mmg_src(%rip), %r9
    movl %ecx, (%r9,%rbx,4)
    leaq mmg_dst(%rip), %r9
    movl %edx, (%r9,%rbx,4)
    movq %rsi, %r10
    shlq $20, %r10  # w 左移 20 位，低 20 位放下标
    orq %rbx, %r10
    leaq mmg_keys(%rip), %r9
    movq %r10, (%r9,%rbx,8)
    incl %ebx
    jmp .LminMaxWeightbuild
.LminMaxWeightbuilt:
    leaq mmg_keys(%rip), %rdi
    movl %r14d, %esi
    call hs64
    leaq mmg_head(%rip), %r9
    xorl %ecx, %ecx
.LminMaxWeightih:
    cmpl %r12d, %ecx
    jge .LminMaxWeightih_done
    movl $-1, (%r9,%rcx,4)
    incl %ecx
    jmp .LminMaxWeightih
.LminMaxWeightih_done:
    xorl %ebx, %ebx  # 排序后的位置
    xorl %r15d, %r15d  # 邻接表条目数
.LminMaxWeightcsr:
    cmpl %r14d, %ebx
    jge .LminMaxWeightcsr_done
    leaq mmg_keys(%rip), %r9
    movq (%r9,%rbx,8), %rax
    movl %eax, %ecx
    andl $1048575, %ecx  # 原始边下标
    leaq mmg_dst(%rip), %r9
    movl (%r9,%rcx,4), %edx  # v：反向边的起点
    leaq mmg_src(%rip), %r9
    movl (%r9,%rcx,4), %esi  # u：反向边的终点
    leaq mmg_head(%rip), %r10
    movl (%r10,%rdx,4), %r11d
    leaq mmg_next(%rip), %r9
    movl %r11d, (%r9,%r15,4)
    movl %r15d, (%r10,%rdx,4)
    leaq mmg_to(%rip), %r9
    movl %esi, (%r9,%r15,4)
    leaq mmg_eidx(%rip), %r9
    movl %ebx, (%r9,%r15,4)
    incl %r15d
    incl %ebx
    jmp .LminMaxWeightcsr
.LminMaxWeightcsr_done:
    movl %r14d, %edi
    decl %edi
    call mmg_check
    cmpl %r12d, %eax
    jne .LminMaxWeightimpossible
    xorl %ebx, %ebx  # lo
    movl %r14d, %ebp
    decl %ebp  # hi
.LminMaxWeightbs:
    cmpl %ebp, %ebx
    jge .LminMaxWeightbs_done
    leal (%rbx,%rbp,1), %r15d
    sarl $1, %r15d
    movl %r15d, %edi
    call mmg_check
    cmpl %r12d, %eax
    jne .LminMaxWeightbs_lo
    movl %r15d, %ebp
    jmp .LminMaxWeightbs
.LminMaxWeightbs_lo:
    leal 1(%r15), %ebx
    jmp .LminMaxWeightbs
.LminMaxWeightbs_done:
    leaq mmg_keys(%rip), %r9
    movq (%r9,%rbx,8), %rax
    shrq $20, %rax
    jmp .LminMaxWeightout
.LminMaxWeightimpossible:
    movl $-1, %eax
.LminMaxWeightout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # edi = 排序前缀下标限制；返回 eax = 反图中从 0 可达的节点数
mmg_check:
    pushq %rbx
    pushq %rbp
    leaq mmg_head(%rip), %rbp
    leaq mmg_next(%rip), %rbx
    leaq mmg_vis(%rip), %r8
    xorl %ecx, %ecx
.Lmmg_checkcv:
    cmpl %r12d, %ecx
    jge .Lmmg_checkcv_done
    movb $0, (%r8,%rcx,1)
    incl %ecx
    jmp .Lmmg_checkcv
.Lmmg_checkcv_done:
    leaq mmg_queue(%rip), %r9
    movl $0, (%r9)
    movb $1, (%r8)
    movl $0, %r10d  # 队列头
    movl $1, %r11d  # 队列尾
    movl $1, %eax  # 已访问节点数
.Lmmg_checkbfs:
    cmpl %r11d, %r10d
    jge .Lmmg_checkbfs_done
    movl (%r9,%r10,4), %ecx
    incl %r10d
    movl (%rbp,%rcx,4), %edx
.Lmmg_checkadj:
    cmpl $-1, %edx
    je .Lmmg_checkbfs
    leaq mmg_eidx(%rip), %rsi
    movl (%rsi,%rdx,4), %esi
    cmpl %edi, %esi
    jg .Lmmg_checkadj_next
    leaq mmg_to(%rip), %rsi
    movl (%rsi,%rdx,4), %esi
    cmpb $0, (%r8,%rsi,1)
    jne .Lmmg_checkadj_next
    movb $1, (%r8,%rsi,1)
    movl %esi, (%r9,%r11,4)
    incl %r11d
    incl %eax
.Lmmg_checkadj_next:
    movl (%rbx,%rdx,4), %edx
    jmp .Lmmg_checkadj
.Lmmg_checkbfs_done:
    popq %rbp
    popq %rbx
    ret
    # hs64: 升序堆排序，rdi = qword 数组，esi = 元素个数
hs64:
    pushq %rbx
    movl %esi, %r11d
    cmpl $2, %r11d
    jl .Lhs64hdone
    movl %r11d, %ebx
    sarl $1, %ebx
    decl %ebx
.Lhs64hbuild:
    js .Lhs64hext_start
    movl %ebx, %r9d
    movl %r11d, %r10d
    call hs64_sift
    decl %ebx
    jmp .Lhs64hbuild
.Lhs64hext_start:
    movl %r11d, %ebx
    decl %ebx
.Lhs64hext:
    testl %ebx, %ebx
    jle .Lhs64hdone
    movq (%rdi), %rax
    movq (%rdi,%rbx,8), %rcx
    movq %rcx, (%rdi)
    movq %rax, (%rdi,%rbx,8)
    xorl %r9d, %r9d
    movl %ebx, %r10d
    call hs64_sift
    decl %ebx
    jmp .Lhs64hext
.Lhs64hdone:
    popq %rbx
    ret
    # rdi = 数组，r9d = 下沉起点，r10d = 堆大小
hs64_sift:
.Lhs64_siftsloop:
    leal 1(%r9,%r9,1), %eax
    cmpl %r10d, %eax
    jge .Lhs64_siftsret
    leal 1(%rax), %edx
    cmpl %r10d, %edx
    jge .Lhs64_siftschild
    movq (%rdi,%rax,8), %rcx
    movq (%rdi,%rdx,8), %rsi
    cmpq %rcx, %rsi
    jle .Lhs64_siftschild
    movl %edx, %eax
.Lhs64_siftschild:
    movq (%rdi,%rax,8), %rcx
    movq (%rdi,%r9,8), %rdx
    cmpq %rdx, %rcx
    jle .Lhs64_siftsret
    movq %rcx, (%rdi,%r9,8)
    movq %rdx, (%rdi,%rax,8)
    movl %eax, %r9d
    jmp .Lhs64_siftsloop
.Lhs64_siftsret:
    ret
    .section .note.GNU-stack,"",@progbits

