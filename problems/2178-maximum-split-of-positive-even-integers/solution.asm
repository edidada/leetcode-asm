; LeetCode 2178. Maximum Split of Positive Even Integers
; long long* maximumEvenSplit(long long finalSum, int* returnSize)
;
; 贪心：依次拿 2,4,6,...，只要「剩下 - 当前 > 当前」就继续，否则把剩余整块塞进最后一项。

section .bss
res78: resq 100005

section .text
global maximumEvenSplit
maximumEvenSplit:
    push    rbx
    push    r12
    mov     r8, rdi                  ; 剩余
    test    r8, 1
    jz      .even
    mov     dword [rsi], 0
    lea     rax, [rel res78]
    pop     r12
    pop     rbx
    ret
.even:
    lea     rbx, [rel res78]
    xor     r12d, r12d               ; 个数
    mov     r9, 2                    ; 当前候选
.loop:
    mov     rax, r8
    sub     rax, r9
    cmp     rax, r9
    jle     .last
    movsxd  rcx, r12d
    mov     [rbx + rcx*8], r9
    inc     r12d
    sub     r8, r9
    add     r9, 2
    jmp     .loop
.last:
    movsxd  rcx, r12d
    mov     [rbx + rcx*8], r8
    inc     r12d
    mov     [rsi], r12d
    mov     rax, rbx
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
