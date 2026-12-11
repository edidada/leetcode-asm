# LeetCode 2295. Replace Elements in an Array
# int *arrayChange(int *nums, int numsSize, int **operations,
#                  int operationsSize, int *operationsColSize, int *returnSize)
# 每次操作把值 operations[i][0] 替换成 operations[i][1]。
# 用开放寻址哈希表维护「值 -> 当前下标」，这样 O(1) 就能找到旧值的位置。
# 新值插入时覆盖旧槽位；被替换掉的旧值即使留下过期记录也不影响查询。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = operations,
#                     ecx = operationsSize, r8 = operationsColSize,
#                     r9 = returnSize, 返回值 rax

    .text
    .globl  arrayChange
    .type   arrayChange, @function
arrayChange:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # nums
    movq    %rdx, %r12              # operations
    movl    %ecx, %r13d             # operationsSize
    movq    %r9, %r14               # returnSize
    movl    %esi, (%r14)

    # 清空哈希表的 key（value 均 >= 1，0 表示空槽）
    leaq    change_keys(%rip), %r8
    xorl    %ecx, %ecx
.Lac_clear:
    cmpl    $262144, %ecx
    jge     .Lac_build
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lac_clear

    # 初始 nums 中每个值 -> 下标
.Lac_build:
    xorl    %ecx, %ecx
.Lac_build_loop:
    cmpl    %esi, %ecx
    jge     .Lac_ops_init
    movl    (%rbx,%rcx,4), %edi
    movl    %ecx, %edx
    call    .Lchange_insert
    incl    %ecx
    jmp     .Lac_build_loop

.Lac_ops_init:
    xorl    %ecx, %ecx
.Lac_ops_loop:
    cmpl    %r13d, %ecx
    jge     .Lac_done
    movq    (%r12,%rcx,8), %rax
    movl    (%rax), %edi            # 旧值
    movl    4(%rax), %r10d          # 新值

    call    .Lchange_lookup         # eax = 旧值下标
    movl    %eax, %edx
    movl    %r10d, (%rbx,%rdx,4)    # nums[index] = 新值

    movl    %r10d, %edi
    call    .Lchange_insert         # 新值 -> index
    incl    %ecx
    jmp     .Lac_ops_loop

.Lac_done:
    movq    %rbx, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   arrayChange, .-arrayChange

# change_lookup: edi = value, 返回 eax = index；只破坏 eax, r9, r11
.Lchange_lookup:
    leaq    change_keys(%rip), %r9
    movl    %edi, %eax
    movl    $0x9e3779b1, %r11d
    imull   %r11d, %eax
    andl    $262143, %eax
.Lcl_loop:
    movl    (%r9,%rax,4), %r11d
    testl   %r11d, %r11d
    jz      .Lcl_miss
    cmpl    %edi, %r11d
    je      .Lcl_found
    incl    %eax
    andl    $262143, %eax
    jmp     .Lcl_loop
.Lcl_found:
    leaq    change_vals(%rip), %r9
    movl    (%r9,%rax,4), %eax
    ret
.Lcl_miss:
    xorl    %eax, %eax
    ret

# change_insert: edi = value, edx = index；只破坏 eax, r9, r11
.Lchange_insert:
    leaq    change_keys(%rip), %r9
    movl    %edi, %eax
    movl    $0x9e3779b1, %r11d
    imull   %r11d, %eax
    andl    $262143, %eax
.Lci_loop:
    movl    (%r9,%rax,4), %r11d
    testl   %r11d, %r11d
    jz      .Lci_empty
    cmpl    %edi, %r11d
    je      .Lci_store
    incl    %eax
    andl    $262143, %eax
    jmp     .Lci_loop
.Lci_empty:
    movl    %edi, (%r9,%rax,4)
.Lci_store:
    leaq    change_vals(%rip), %r9
    movl    %edx, (%r9,%rax,4)
    ret

    .bss
    .align  4
change_keys:
    .zero   1048576
    .align  4
change_vals:
    .zero   1048576

    .section .note.GNU-stack,"",@progbits