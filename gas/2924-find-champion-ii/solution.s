# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2924. Find Champion II
    # int findChampion(int n, int** edges, int edgesSize, int* edgesColSize)
    #
    .bss
    .balign 4
ind9e:
    .zero 128 * 4
    .text
    .globl findChampion
findChampion:
    pushq %rbx
    leaq ind9e(%rip), %r8
    xorl %ecx, %ecx
.LfindChampionz:
    cmpl $128, %ecx
    jge .LfindChampionzd
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LfindChampionz
.LfindChampionzd:
    xorl %r9d, %r9d
.LfindChampionl:
    cmpl %edx, %r9d
    jge .LfindChampionld
    movslq %r9d, %rax
    movq (%rsi,%rax,8), %r10
    movslq 4(%r10), %r11
    incl (%r8,%r11,4)
    incl %r9d
    jmp .LfindChampionl
.LfindChampionld:
    xorl %eax, %eax
    movl $-1, %ebx
    xorl %ecx, %ecx
.LfindChampionc:
    cmpl %edi, %ecx
    jge .LfindChampioncd
    movslq %ecx, %rdx
    cmpl $0, (%r8,%rdx,4)
    jne .LfindChampioncn
    incl %eax
    movl %ecx, %ebx
.LfindChampioncn:
    incl %ecx
    jmp .LfindChampionc
.LfindChampioncd:
    cmpl $1, %eax
    jne .LfindChampionnf
    movl %ebx, %eax
    popq %rbx
    ret
.LfindChampionnf:
    movl $-1, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

