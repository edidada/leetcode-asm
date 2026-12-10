# LeetCode 2191. Sort the Jumbled Numbers
# int *sortJumbled(int *mapping, int mappingSize, int *nums, int numsSize,
#                  int *returnSize)
# 先把每个数字按 mapping 转换成映射值，再对下标做稳定排序，
# 最后按排序后的下标输出原数组。映射值可能超过 32 位，用 64 位保存。
#
# System V AMD64 ABI: rdi = mapping, esi = mappingSize, rdx = nums,
#                     ecx = numsSize, r8 = returnSize

    .text
    .globl  sortJumbled
    .type   sortJumbled, @function
sortJumbled:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # mapping
    movq    %rdx, %r13              # nums
    movl    %ecx, %r14d             # n
    movq    %r8, %r15               # returnSize

    leaq    jumble_mapped(%rip), %r11
    xorl    %ebx, %ebx
.Lsj_map_loop:
    cmpl    %r14d, %ebx
    jge     .Lsj_map_done
    movl    (%r13,%rbx,4), %eax
    testl   %eax, %eax
    jnz     .Lsj_map_nonzero

    movl    (%r12), %eax            # 数字 0 映射为 mapping[0]
    movq    %rax, (%r11,%rbx,8)
    jmp     .Lsj_map_next

.Lsj_map_nonzero:
    movl    %eax, %r8d              # 当前数字
    xorl    %r9d, %r9d              # 映射值
    movq    $1, %r10                # 位权
.Lsj_map_digit:
    testl   %r8d, %r8d
    jz      .Lsj_map_store
    movl    %r8d, %eax
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx                    # eax = 商, edx = 最低位
    movl    %eax, %r8d
    movl    (%r12,%rdx,4), %eax
    imulq   %r10, %rax
    addq    %rax, %r9
    imulq   $10, %r10, %r10
    jmp     .Lsj_map_digit
.Lsj_map_store:
    movq    %r9, (%r11,%rbx,8)

.Lsj_map_next:
    incl    %ebx
    jmp     .Lsj_map_loop

.Lsj_map_done:
    leaq    jumble_index(%rip), %r11
    xorl    %ebx, %ebx
.Lsj_init_index:
    cmpl    %r14d, %ebx
    jge     .Lsj_sort
    movl    %ebx, (%r11,%rbx,4)
    incl    %ebx
    jmp     .Lsj_init_index

.Lsj_sort:
    movl    %r14d, %ecx
    call    .Lmerge_sort_idx

    leaq    jumble_index(%rip), %r11
    leaq    jumble_result(%rip), %r10
    xorl    %ebx, %ebx
.Lsj_build:
    cmpl    %r14d, %ebx
    jge     .Lsj_finish
    movl    (%r11,%rbx,4), %eax
    movl    (%r13,%rax,4), %eax
    movl    %eax, (%r10,%rbx,4)
    incl    %ebx
    jmp     .Lsj_build

.Lsj_finish:
    movl    %r14d, (%r15)
    movq    %r10, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   sortJumbled, .-sortJumbled

# 按 jumble_mapped 对 jumble_index 做稳定归并排序；ecx = n
.Lmerge_sort_idx:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movl    %ecx, %r15d             # n
    leaq    jumble_mapped(%rip), %rbp
    leaq    jumble_index(%rip), %r12
    leaq    jumble_tmp(%rip), %r13
    movl    $1, %r14d               # width

.Lsi_width_loop:
    cmpl    %r15d, %r14d
    jge     .Lsi_done
    xorl    %ebx, %ebx              # left

.Lsi_block_loop:
    cmpl    %r15d, %ebx
    jge     .Lsi_next_width

    leal    (%rbx,%r14), %r8d
    cmpl    %r15d, %r8d
    cmovg   %r15d, %r8d             # mid = min(left + width, n)
    movl    %r8d, %r9d

    leal    (%rbx,%r14,2), %r10d
    cmpl    %r15d, %r10d
    cmovg   %r15d, %r10d            # right = min(left + 2*width, n)
    movl    %r10d, %r11d

    movl    %ebx, %edx              # k
    movl    %ebx, %eax              # i
    movl    %r9d, %ecx              # j

.Lsi_merge_loop:
    cmpl    %r9d, %eax
    jge     .Lsi_copy_right
    cmpl    %r11d, %ecx
    jge     .Lsi_copy_left

    movl    (%r12,%rax,4), %esi
    movl    (%r12,%rcx,4), %edi
    movq    (%rbp,%rsi,8), %rsi
    movq    (%rbp,%rdi,8), %rdi
    cmpq    %rdi, %rsi
    jg      .Lsi_take_right

    # 相等时取左边的元素，保证稳定
    movl    (%r12,%rax,4), %esi
    movl    %esi, (%r13,%rdx,4)
    incl    %eax
    incl    %edx
    jmp     .Lsi_merge_loop

.Lsi_take_right:
    movl    (%r12,%rcx,4), %esi
    movl    %esi, (%r13,%rdx,4)
    incl    %ecx
    incl    %edx
    jmp     .Lsi_merge_loop

.Lsi_copy_left:
    cmpl    %r9d, %eax
    jge     .Lsi_block_done
    movl    (%r12,%rax,4), %esi
    movl    %esi, (%r13,%rdx,4)
    incl    %eax
    incl    %edx
    jmp     .Lsi_copy_left

.Lsi_copy_right:
    cmpl    %r11d, %ecx
    jge     .Lsi_block_done
    movl    (%r12,%rcx,4), %esi
    movl    %esi, (%r13,%rdx,4)
    incl    %ecx
    incl    %edx
    jmp     .Lsi_copy_right

.Lsi_block_done:
    leal    (%rbx,%r14,2), %ebx
    jmp     .Lsi_block_loop

.Lsi_next_width:
    xorl    %eax, %eax
.Lsi_copy_back:
    cmpl    %r15d, %eax
    jge     .Lsi_copied_back
    movl    (%r13,%rax,4), %esi
    movl    %esi, (%r12,%rax,4)
    incl    %eax
    jmp     .Lsi_copy_back
.Lsi_copied_back:
    addl    %r14d, %r14d
    jmp     .Lsi_width_loop

.Lsi_done:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
jumble_mapped:
    .zero   240008
jumble_index:
    .zero   120004
jumble_tmp:
    .zero   120004
jumble_result:
    .zero   120004

    .section .note.GNU-stack,"",@progbits