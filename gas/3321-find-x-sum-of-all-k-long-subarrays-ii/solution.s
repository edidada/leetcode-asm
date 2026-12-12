# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3321. Find X-Sum of All K-Long Subarrays II
    # int *findXSum(int *nums, int numsSize, int k, int x, int *returnSize)
    # 滑动窗口 + 平衡树（Treap）。
    #
    # 对每个窗口，需要按 (出现次数, 数值) 取前 x 个不同的值并求和。
    # 把每个不同的值表示成 key = (freq << 32) | value，用 Treap 维护；
    # 每个结点同时维护子树结点数与子树 value*freq 之和，
    # 于是可以在 O(log n) 内查询 Top-x 的和。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = x, r8 = returnSize
    .bss
    .balign 8
t3321_key:
    .zero 100005 * 8
t3321_prio:
    .zero 100005 * 8
t3321_sm:
    .zero 100005 * 8
    .balign 4
t3321_lc:
    .zero 100005 * 4
t3321_rc:
    .zero 100005 * 4
t3321_sz:
    .zero 100005 * 4
t3321_vals:
    .zero 100005 * 4
t3321_rank:
    .zero 100005 * 4
t3321_cnt:
    .zero 100005 * 4
t3321_res:
    .zero 100005 * 4
t3321_root:
    .zero 1 * 4
    .text
    .globl findXSum
findXSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movl %ecx, %r15d  # x
    movq %r8, %rbx  # returnSize
    # 清空输出
    leaq t3321_res(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    rep stosl
    # 复制并排序，做坐标压缩
    leaq t3321_vals(%rip), %rdi
    movq %r12, %rsi
    movl %r13d, %ecx
    rep movsl
    leaq t3321_vals(%rip), %rdi
    movl %r13d, %esi
    call t3321_sort
    leaq t3321_vals(%rip), %r8
    xorl %ecx, %ecx  # 读指针
    xorl %edx, %edx  # 写指针
.LfindXSumuniq:
    cmpl %r13d, %ecx
    jge .LfindXSumuniq_done
    movl (%r8,%rcx,4), %eax
    testl %edx, %edx
    jz .LfindXSumu_put
    leal -1(%rdx), %r9d
    cmpl (%r8,%r9,4), %eax
    je .LfindXSumu_skip
.LfindXSumu_put:
    movl %eax, (%r8,%rdx,4)
    incl %edx
.LfindXSumu_skip:
    incl %ecx
    jmp .LfindXSumuniq
.LfindXSumuniq_done:
    movl %edx, %ebp  # d = 不同值个数
    # 计算每个位置压缩后的 rank
    xorl %ecx, %ecx
.LfindXSumrank:
    cmpl %r13d, %ecx
    jge .LfindXSuminit_cnt
    movslq (%r12,%rcx,4), %rax
    xorl %esi, %esi
    leal -1(%rbp), %edi
.LfindXSumbs:
    cmpl %edi, %esi
    jge .LfindXSumbsf
    leal (%rsi,%rdi,1), %r10d
    shrl $1, %r10d
    leaq t3321_vals(%rip), %r11
    cmpl (%r11,%r10,4), %eax
    jle .LfindXSumbs_left
    leal 1(%r10), %esi
    jmp .LfindXSumbs
.LfindXSumbs_left:
    movl %r10d, %edi
    jmp .LfindXSumbs
.LfindXSumbsf:
    leaq t3321_rank(%rip), %r11
    movl %esi, (%r11,%rcx,4)
    incl %ecx
    jmp .LfindXSumrank
.LfindXSuminit_cnt:
    leaq t3321_cnt(%rip), %rdi
    movl %ebp, %ecx
    xorl %eax, %eax
    rep stosl
    # 清空 Treap 数组（0..d）
    leal 1(%rbp), %ecx
    leaq t3321_key(%rip), %rdi
    xorl %eax, %eax
    rep stosq
    leal 1(%rbp), %ecx
    leaq t3321_prio(%rip), %rdi
    rep stosq
    leal 1(%rbp), %ecx
    leaq t3321_sm(%rip), %rdi
    rep stosq
    leal 1(%rbp), %ecx
    leaq t3321_lc(%rip), %rdi
    rep stosl
    leal 1(%rbp), %ecx
    leaq t3321_rc(%rip), %rdi
    rep stosl
    leal 1(%rbp), %ecx
    leaq t3321_sz(%rip), %rdi
    rep stosl
    movl $0, t3321_root(%rip)
    # 加入前 k 个元素
    xorl %ebp, %ebp
.LfindXSumfirst:
    cmpl %r14d, %ebp
    jge .LfindXSumwindows
    leaq t3321_rank(%rip), %r8
    movl (%r8,%rbp,4), %edi
    call t3321_add
    incl %ebp
    jmp .LfindXSumfirst
.LfindXSumwindows:
    movl %r13d, %eax
    subl %r14d, %eax
    incl %eax
    movl %eax, (%rbx)
    testl %eax, %eax
    jle .LfindXSumdone
    movl %eax, %ebp  # 窗口数
    xorl %r10d, %r10d  # 起点
.LfindXSumwinloop:
    cmpl %ebp, %r10d
    jge .LfindXSumdone
    movl t3321_root(%rip), %edi
    movl %r15d, %esi
    pushq %r10
    call t3321_top
    popq %r10
    leaq t3321_res(%rip), %r8
    movl %eax, (%r8,%r10,4)
    movl %r10d, %eax
    addl %r14d, %eax
    cmpl %r13d, %eax
    jge .LfindXSumwinnext
    leaq t3321_rank(%rip), %r8
    movl (%r8,%r10,4), %edi
    pushq %r10
    call t3321_rem
    popq %r10
    leaq t3321_rank(%rip), %r8
    movl %r10d, %eax
    addl %r14d, %eax
    movl (%r8,%rax,4), %edi
    pushq %r10
    call t3321_add
    popq %r10
.LfindXSumwinnext:
    incl %r10d
    jmp .LfindXSumwinloop
.LfindXSumdone:
    leaq t3321_res(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3321_update: 重算结点 id 的 size 与 sum
    #   edi = 结点编号
    # ---------------------------------------------------------------
t3321_update:
    leaq t3321_lc(%rip), %r8
    movl (%r8,%rdi,4), %eax
    leaq t3321_rc(%rip), %r9
    movl (%r9,%rdi,4), %ecx
    leaq t3321_sz(%rip), %r10
    movl (%r10,%rax,4), %edx
    addl (%r10,%rcx,4), %edx
    incl %edx
    movl %edx, (%r10,%rdi,4)
    leaq t3321_sm(%rip), %r10
    movq (%r10,%rax,8), %rdx
    addq (%r10,%rcx,8), %rdx
    leaq t3321_key(%rip), %r11
    movq (%r11,%rdi,8), %rsi
    movq %rsi, %r11
    shrq $32, %r11
    movl %esi, %esi
    imulq %rsi, %r11
    addq %r11, %rdx
    movq %rdx, (%r10,%rdi,8)
    ret
    # ---------------------------------------------------------------
    # t3321_rotr: 右旋，返回新的子树根
    # ---------------------------------------------------------------
t3321_rotr:
    pushq %rbx
    pushq %r12
    movl %edi, %r12d
    leaq t3321_lc(%rip), %r8
    movl (%r8,%r12,4), %ebx
    leaq t3321_rc(%rip), %r9
    movl (%r9,%rbx,4), %ecx
    movl %ecx, (%r8,%r12,4)
    movl %r12d, (%r9,%rbx,4)
    movl %r12d, %edi
    call t3321_update
    movl %ebx, %edi
    call t3321_update
    movl %ebx, %eax
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3321_rotl: 左旋，返回新的子树根
    # ---------------------------------------------------------------
t3321_rotl:
    pushq %rbx
    pushq %r12
    movl %edi, %r12d
    leaq t3321_rc(%rip), %r8
    movl (%r8,%r12,4), %ebx
    leaq t3321_lc(%rip), %r9
    movl (%r9,%rbx,4), %ecx
    movl %ecx, (%r8,%r12,4)
    movl %r12d, (%r9,%rbx,4)
    movl %r12d, %edi
    call t3321_update
    movl %ebx, %edi
    call t3321_update
    movl %ebx, %eax
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3321_ins: 插入结点
    #   edi = 子树根, rsi = key, edx = 结点编号, 返回新根
    # ---------------------------------------------------------------
t3321_ins:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edx, %r12d
    movq %rsi, %r13
    testl %edi, %edi
    jz .Lt3321_insnew
    movl %edi, %ebx
    leaq t3321_key(%rip), %r8
    movq (%r8,%rbx,8), %rax
    cmpq %rax, %r13
    jl .Lt3321_insgo_left
    leaq t3321_rc(%rip), %r8
    movl (%r8,%rbx,4), %edi
    movq %r13, %rsi
    movl %r12d, %edx
    call t3321_ins
    leaq t3321_rc(%rip), %r8
    movl %eax, (%r8,%rbx,4)
    leaq t3321_prio(%rip), %r8
    movq (%r8,%rax,8), %r9
    movq (%r8,%rbx,8), %r10
    cmpq %r10, %r9
    jbe .Lt3321_insupd
    movl %ebx, %edi
    call t3321_rotl
    movl %eax, %ebx
    jmp .Lt3321_insupd
.Lt3321_insgo_left:
    leaq t3321_lc(%rip), %r8
    movl (%r8,%rbx,4), %edi
    movq %r13, %rsi
    movl %r12d, %edx
    call t3321_ins
    leaq t3321_lc(%rip), %r8
    movl %eax, (%r8,%rbx,4)
    leaq t3321_prio(%rip), %r8
    movq (%r8,%rax,8), %r9
    movq (%r8,%rbx,8), %r10
    cmpq %r10, %r9
    jbe .Lt3321_insupd
    movl %ebx, %edi
    call t3321_rotr
    movl %eax, %ebx
.Lt3321_insupd:
    movl %ebx, %edi
    call t3321_update
    movl %ebx, %eax
    jmp .Lt3321_insout
.Lt3321_insnew:
    movl %r12d, %ecx
    leaq t3321_key(%rip), %r8
    movq %r13, (%r8,%rcx,8)
    # 优先级 = splitmix64(key)
    movq %r13, %r10
    movq $11400714819323198485, %rax
    addq %rax, %r10
    movq %r10, %rax
    shrq $30, %rax
    xorq %rax, %r10
    movq $13787848793156543929, %rax
    imulq %rax, %r10
    movq %r10, %rax
    shrq $27, %rax
    xorq %rax, %r10
    movq $10723151780598845931, %rax
    imulq %rax, %r10
    movq %r10, %rax
    shrq $31, %rax
    xorq %rax, %r10
    leaq t3321_prio(%rip), %r8
    movq %r10, (%r8,%rcx,8)
    leaq t3321_lc(%rip), %r8
    movl $0, (%r8,%rcx,4)
    leaq t3321_rc(%rip), %r8
    movl $0, (%r8,%rcx,4)
    leaq t3321_sz(%rip), %r8
    movl $1, (%r8,%rcx,4)
    movq %r13, %rax
    movq %rax, %rdx
    shrq $32, %rdx
    movl %eax, %eax
    imulq %rax, %rdx
    leaq t3321_sm(%rip), %r8
    movq %rdx, (%r8,%rcx,8)
    movl %r12d, %eax
.Lt3321_insout:
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3321_era: 删除 key 对应的结点
    #   edi = 子树根, rsi = key, 返回新根
    # ---------------------------------------------------------------
t3321_era:
    testl %edi, %edi
    jz .Lt3321_erazero
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %ebx
    movq %rsi, %r13
    leaq t3321_key(%rip), %r8
    movq (%r8,%rbx,8), %rax
    cmpq %rax, %r13
    jl .Lt3321_eraleft
    jg .Lt3321_eraright
    leaq t3321_lc(%rip), %r8
    movl (%r8,%rbx,4), %eax
    leaq t3321_rc(%rip), %r9
    movl (%r9,%rbx,4), %ecx
    testl %eax, %eax
    jz .Lt3321_eraret_r
    testl %ecx, %ecx
    jz .Lt3321_eraret_l
    leaq t3321_prio(%rip), %r10
    movq (%r10,%rax,8), %rdx
    movq (%r10,%rcx,8), %rsi
    cmpq %rsi, %rdx
    jb .Lt3321_erarot_left
    movl %ebx, %edi
    call t3321_rotr
    movl %eax, %ebx
    leaq t3321_rc(%rip), %r8
    movl (%r8,%rbx,4), %edi
    movq %r13, %rsi
    call t3321_era
    leaq t3321_rc(%rip), %r8
    movl %eax, (%r8,%rbx,4)
    jmp .Lt3321_eraupd
.Lt3321_erarot_left:
    movl %ebx, %edi
    call t3321_rotl
    movl %eax, %ebx
    leaq t3321_lc(%rip), %r8
    movl (%r8,%rbx,4), %edi
    movq %r13, %rsi
    call t3321_era
    leaq t3321_lc(%rip), %r8
    movl %eax, (%r8,%rbx,4)
.Lt3321_eraupd:
    movl %ebx, %edi
    call t3321_update
    movl %ebx, %eax
    jmp .Lt3321_eraout
.Lt3321_eraret_l:
    jmp .Lt3321_eraout
.Lt3321_eraret_r:
    movl %ecx, %eax
    jmp .Lt3321_eraout
.Lt3321_eraleft:
    leaq t3321_lc(%rip), %r8
    movl (%r8,%rbx,4), %edi
    movq %r13, %rsi
    call t3321_era
    leaq t3321_lc(%rip), %r8
    movl %eax, (%r8,%rbx,4)
    movl %ebx, %edi
    call t3321_update
    movl %ebx, %eax
    jmp .Lt3321_eraout
.Lt3321_eraright:
    leaq t3321_rc(%rip), %r8
    movl (%r8,%rbx,4), %edi
    movq %r13, %rsi
    call t3321_era
    leaq t3321_rc(%rip), %r8
    movl %eax, (%r8,%rbx,4)
    movl %ebx, %edi
    call t3321_update
    movl %ebx, %eax
    jmp .Lt3321_eraout
.Lt3321_erazero:
    xorl %eax, %eax
    ret
.Lt3321_eraout:
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3321_top: 前 x 个结点的 value*freq 之和
    #   edi = 根, esi = x, 返回 rax
    # ---------------------------------------------------------------
t3321_top:
    xorl %eax, %eax
    movl %edi, %edx
    movl %esi, %ecx
.Lt3321_toploop:
    testl %edx, %edx
    jz .Lt3321_topdone
    testl %ecx, %ecx
    jle .Lt3321_topdone
    leaq t3321_rc(%rip), %r8
    movl (%r8,%rdx,4), %r9d
    leaq t3321_sz(%rip), %r10
    movl (%r10,%r9,4), %r11d
    cmpl %r11d, %ecx
    jle .Lt3321_topgo_right
    leaq t3321_sm(%rip), %r10
    addq (%r10,%r9,8), %rax
    subl %r11d, %ecx
    leaq t3321_key(%rip), %r8
    movq (%r8,%rdx,8), %r11
    movq %r11, %rsi
    shrq $32, %rsi
    movl %r11d, %r11d
    imulq %rsi, %r11
    addq %r11, %rax
    decl %ecx
    leaq t3321_lc(%rip), %r8
    movl (%r8,%rdx,4), %edx
    jmp .Lt3321_toploop
.Lt3321_topgo_right:
    movl %r9d, %edx
    jmp .Lt3321_toploop
.Lt3321_topdone:
    ret
    # ---------------------------------------------------------------
    # t3321_add: 让 rank = edi 的计数加一
    # ---------------------------------------------------------------
t3321_add:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %ebx
    leaq t3321_vals(%rip), %r8
    movl (%r8,%rbx,4), %r12d  # value
    leaq t3321_cnt(%rip), %r9
    movl (%r9,%rbx,4), %r13d  # 旧频率
    testl %r13d, %r13d
    jz .Lt3321_addnorem
    movq %r13, %rsi
    shlq $32, %rsi
    movl %r12d, %ecx
    orq %rcx, %rsi
    movl t3321_root(%rip), %edi
    call t3321_era
    movl %eax, t3321_root(%rip)
.Lt3321_addnorem:
    incl %r13d
    leaq t3321_cnt(%rip), %r9
    movl %r13d, (%r9,%rbx,4)
    movq %r13, %rsi
    shlq $32, %rsi
    movl %r12d, %ecx
    orq %rcx, %rsi
    leal 1(%rbx), %edx
    movl t3321_root(%rip), %edi
    call t3321_ins
    movl %eax, t3321_root(%rip)
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3321_rem: 让 rank = edi 的计数减一
    # ---------------------------------------------------------------
t3321_rem:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %ebx
    leaq t3321_vals(%rip), %r8
    movl (%r8,%rbx,4), %r12d
    leaq t3321_cnt(%rip), %r9
    movl (%r9,%rbx,4), %r13d
    movq %r13, %rsi
    shlq $32, %rsi
    movl %r12d, %ecx
    orq %rcx, %rsi
    movl t3321_root(%rip), %edi
    call t3321_era
    movl %eax, t3321_root(%rip)
    decl %r13d
    leaq t3321_cnt(%rip), %r9
    movl %r13d, (%r9,%rbx,4)
    testl %r13d, %r13d
    jz .Lt3321_remout
    movq %r13, %rsi
    shlq $32, %rsi
    movl %r12d, %ecx
    orq %rcx, %rsi
    leal 1(%rbx), %edx
    movl t3321_root(%rip), %edi
    call t3321_ins
    movl %eax, t3321_root(%rip)
.Lt3321_remout:
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3321_sort: 原地升序堆排序
    #   rdi = 数组, esi = 长度
    # ---------------------------------------------------------------
t3321_sort:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    movl %r13d, %r14d
    sarl $1, %r14d
    decl %r14d
.Lt3321_sortbuild:
    testl %r14d, %r14d
    js .Lt3321_sortbuild_done
    movq %r12, %rdi
    movl %r14d, %esi
    movl %r13d, %edx
    call t3321_sift
    decl %r14d
    jmp .Lt3321_sortbuild
.Lt3321_sortbuild_done:
    movl %r13d, %r14d
    decl %r14d
.Lt3321_sortextract:
    cmpl $0, %r14d
    jle .Lt3321_sortdone
    movl (%r12), %eax
    movl (%r12,%r14,4), %ecx
    movl %ecx, (%r12)
    movl %eax, (%r12,%r14,4)
    movq %r12, %rdi
    xorl %esi, %esi
    movl %r14d, %edx
    call t3321_sift
    decl %r14d
    jmp .Lt3321_sortextract
.Lt3321_sortdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
t3321_sift:
    movl %esi, %r8d
.Lt3321_siftloop:
    leal 1(,%r8,2), %r9d
    cmpl %edx, %r9d
    jge .Lt3321_siftdone
    movl %r8d, %r10d
    movl (%rdi,%r9,4), %eax
    cmpl (%rdi,%r8,4), %eax
    jle .Lt3321_siftcheck_r
    movl %r9d, %r10d
.Lt3321_siftcheck_r:
    leal 1(%r9), %r11d
    cmpl %edx, %r11d
    jge .Lt3321_siftmaybe_swap
    movl (%rdi,%r11,4), %eax
    cmpl (%rdi,%r10,4), %eax
    jle .Lt3321_siftmaybe_swap
    movl %r11d, %r10d
.Lt3321_siftmaybe_swap:
    cmpl %r8d, %r10d
    je .Lt3321_siftdone
    movl (%rdi,%r8,4), %eax
    movl (%rdi,%r10,4), %ecx
    movl %ecx, (%rdi,%r8,4)
    movl %eax, (%rdi,%r10,4)
    movl %r10d, %r8d
    jmp .Lt3321_siftloop
.Lt3321_siftdone:
    ret
    .section .note.GNU-stack,"",@progbits

