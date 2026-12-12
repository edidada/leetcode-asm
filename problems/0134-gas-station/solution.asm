; LeetCode 134. Gas Station
; int canCompleteCircuit(int *gas, int gasSize, int *cost, int costSize)
;
; 一次扫描：累计总差值判断是否有解；当前油量为负时把起点后移并清零。

default rel

section .text

global canCompleteCircuit
canCompleteCircuit:
    xor     r8d, r8d
    xor     r9d, r9d
    xor     r10d, r10d
    xor     r11d, r11d
.l:
    cmp     r11d, esi
    jge     .d
    mov     eax, [rdi + r11*4]
    sub     eax, [rdx + r11*4]
    add     r8d, eax
    add     r9d, eax
    test    r9d, r9d
    jns     .nx
    xor     r9d, r9d
    lea     r10d, [r11d + 1]
.nx:
    inc     r11d
    jmp     .l
.d:
    test    r8d, r8d
    js      .neg
    mov     eax, r10d
    ret
.neg:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits