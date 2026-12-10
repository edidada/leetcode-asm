# LeetCode 1944. Number of Visible People in a Queue
# int *canSeePersonsCount(int *heights, int heightsSize, int *returnSize)
# 单调递减栈，从右向左处理。对第 i 个人，弹出所有比它矮的人（每个人
# 都能被看到），若栈非空还能看到第一个不矮于它的人。
#
# System V AMD64 ABI: rdi = heights, esi = heightsSize, rdx = returnSize

    .text
    .globl  canSeePersonsCount
    .type   canSeePersonsCount, @function
canSeePersonsCount:
    movl    %esi, (%rdx)            # *returnSize = n
    leaq    vis_res(%rip), %r9
    leaq    vis_stk(%rip), %r10
    xorl    %r11d, %r11d            # 栈顶（元素个数）
    movl    %esi, %ecx
    decl    %ecx                    # i = n - 1
.Lvp_loop:
    testl   %ecx, %ecx
    js      .Lvp_done
    xorl    %eax, %eax              # 可见人数
    movl    (%rdi,%rcx,4), %edx
.Lvp_pop:
    testl   %r11d, %r11d
    jz      .Lvp_after_pop
    movl    -4(%r10,%r11,4), %esi
    cmpl    %edx, %esi
    jge     .Lvp_after_pop
    decl    %r11d
    incl    %eax
    jmp     .Lvp_pop
.Lvp_after_pop:
    testl   %r11d, %r11d
    jz      .Lvp_store
    incl    %eax
.Lvp_store:
    movl    %eax, (%r9,%rcx,4)
    movl    %edx, (%r10,%r11,4)
    incl    %r11d
    decl    %ecx
    jmp     .Lvp_loop
.Lvp_done:
    movq    %r9, %rax
    ret
    .size   canSeePersonsCount, .-canSeePersonsCount

    .bss
    .align  4
vis_res:
    .zero   400000
vis_stk:
    .zero   400000

    .section .note.GNU-stack,"",@progbits