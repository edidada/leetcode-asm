# LeetCode 1762. Buildings With an Ocean View
# int *findBuildings(int *heights, int heightsSize, int *returnSize)
# 从右往左扫描，维护右侧最高楼高度。当前楼严格高于右侧所有楼时拥有海景。
# 收集到的下标是逆序的，最后再翻转成升序。
#
# System V AMD64 ABI: rdi = heights, esi = heightsSize, rdx = returnSize

    .text
    .globl  findBuildings
    .type   findBuildings, @function
findBuildings:
    movq    %rdx, %r11              # returnSize 指针
    movl    $0, (%r11)
    leaq    ocean_buf(%rip), %r8
    testl   %esi, %esi
    jle     .Lfb_empty

    movl    %esi, %ecx
    decl    %ecx                    # i = n - 1
    movl    $-1, %r9d               # 右侧最高高度
    xorl    %r10d, %r10d            # 结果数量

.Lfb_loop:
    testl   %ecx, %ecx
    js      .Lfb_reverse
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r9d, %eax
    jle     .Lfb_next
    movl    %ecx, (%r8,%r10,4)
    incl    %r10d
    movl    %eax, %r9d
.Lfb_next:
    decl    %ecx
    jmp     .Lfb_loop

.Lfb_reverse:
    xorl    %ecx, %ecx
    movl    %r10d, %edx
    decl    %edx
.Lfb_rev_loop:
    cmpl    %edx, %ecx
    jge     .Lfb_done
    movl    (%r8,%rcx,4), %eax
    movl    (%r8,%rdx,4), %r9d
    movl    %r9d, (%r8,%rcx,4)
    movl    %eax, (%r8,%rdx,4)
    incl    %ecx
    decl    %edx
    jmp     .Lfb_rev_loop

.Lfb_done:
    movl    %r10d, (%r11)
.Lfb_empty:
    movq    %r8, %rax
    ret
    .size   findBuildings, .-findBuildings

    .bss
    .align  4
ocean_buf:
    .zero   400000

    .section .note.GNU-stack,"",@progbits