# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1024. Video Stitching
    # int videoStitching(int** clips, int clipsSize, int* clipsColSize, int time)
    #
    # 贪心跳跃：每轮在所有起点不超过当前覆盖右端的区间里找最远终点，走不动就无解。
    .text
    .globl videoStitching
videoStitching:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %ecx, %r13d
    xorl %r14d, %r14d
    xorl %r15d, %r15d
.LvideoStitchingl:
    cmpl %r13d, %r14d
    jge .LvideoStitchingd
    movl %r14d, %r8d
    xorl %ecx, %ecx
.LvideoStitchingsl:
    cmpl %r12d, %ecx
    jge .LvideoStitchingsld
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rsi
    movl (%rsi), %edx
    cmpl %r14d, %edx
    jg .LvideoStitchingsl2
    movl 4(%rsi), %edx
    cmpl %r8d, %edx
    jle .LvideoStitchingsl2
    movl %edx, %r8d
.LvideoStitchingsl2:
    incl %ecx
    jmp .LvideoStitchingsl
.LvideoStitchingsld:
    cmpl %r14d, %r8d
    jle .LvideoStitchingbad
    movl %r8d, %r14d
    incl %r15d
    jmp .LvideoStitchingl
.LvideoStitchingd:
    movl %r15d, %eax
    jmp .LvideoStitchingout
.LvideoStitchingbad:
    movl $-1, %eax
.LvideoStitchingout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

