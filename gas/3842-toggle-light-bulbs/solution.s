# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3842. Toggle Light Bulbs
    # int *toggleLightBulbs(int *bulbs, int bulbsSize, int *returnSize)
    # 1..100 号灯初始全灭，逐个开关翻转，最后按编号升序输出仍亮着的灯。
    #
    # System V AMD64 ABI: rdi = bulbs, esi = bulbsSize, rdx = returnSize
    .bss
    .balign 4
tb_on:
    .zero 101 * 4
tb_res:
    .zero 101 * 4
    .text
    .globl toggleLightBulbs
toggleLightBulbs:
    pushq %rbx
    movq %rdx, %r10  # returnSize
    leaq tb_on(%rip), %r11
    xorl %eax, %eax
.LtoggleLightBulbsclr:
    cmpl $101, %eax
    jge .LtoggleLightBulbstoggle
    movl $0, (%r11,%rax,4)
    incl %eax
    jmp .LtoggleLightBulbsclr
.LtoggleLightBulbstoggle:
    xorl %ecx, %ecx
.LtoggleLightBulbsloop:
    cmpl %esi, %ecx
    jge .LtoggleLightBulbscollect
    movslq (%rdi,%rcx,4), %rax
    movl (%r11,%rax,4), %edx
    xorl $1, %edx
    movl %edx, (%r11,%rax,4)
    incl %ecx
    jmp .LtoggleLightBulbsloop
.LtoggleLightBulbscollect:
    leaq tb_res(%rip), %r9
    xorl %ebx, %ebx  # 计数器
    movl $1, %ecx
.LtoggleLightBulbspick:
    cmpl $100, %ecx
    jg .LtoggleLightBulbsfin
    movslq %ecx, %rax
    cmpl $0, (%r11,%rax,4)
    je .LtoggleLightBulbspnext
    movslq %ebx, %rax
    movl %ecx, (%r9,%rax,4)
    incl %ebx
.LtoggleLightBulbspnext:
    incl %ecx
    jmp .LtoggleLightBulbspick
.LtoggleLightBulbsfin:
    movl %ebx, (%r10)
    movq %r9, %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

