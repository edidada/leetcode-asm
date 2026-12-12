; LeetCode 1267. Count Servers that Communicate
; int countServers(int** grid, int gridSize, int* gridColSize)
;
; 统计每行每列的服务器数量；某台服务器能与别人通信当且仅当所在行或列数量 > 1。

section .bss
align 16
row_c: resd 256
col_c: resd 256

section .text
global countServers
countServers:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                  ; grid
    mov     r12d, esi                 ; rows
    mov     r13d, [rdx]               ; cols

    lea     rdi, [rel row_c]
    mov     ecx, 256
    xor     eax, eax
    rep stosd
    lea     rdi, [rel col_c]
    mov     ecx, 256
    rep stosd

    lea     r8, [rel row_c]
    lea     r9, [rel col_c]

    xor     r14d, r14d
.rl:
    cmp     r14d, r12d
    jge     .sum
    mov     rax, [rbx + r14*8]
    xor     r15d, r15d
.cl:
    cmp     r15d, r13d
    jge     .rn
    cmp     dword [rax + r15*4], 1
    jne     .cn
    inc     dword [r8 + r14*4]
    inc     dword [r9 + r15*4]
.cn:
    inc     r15d
    jmp     .cl
.rn:
    inc     r14d
    jmp     .rl

.sum:
    xor     r10d, r10d                ; 答案
    xor     r14d, r14d
.s1:
    cmp     r14d, r12d
    jge     .fin
    mov     rax, [rbx + r14*8]
    xor     r15d, r15d
.s2:
    cmp     r15d, r13d
    jge     .s1n
    cmp     dword [rax + r15*4], 1
    jne     .s2n
    cmp     dword [r8 + r14*4], 2
    jge     .add
    cmp     dword [r9 + r15*4], 2
    jl      .s2n
.add:
    inc     r10d
.s2n:
    inc     r15d
    jmp     .s2
.s1n:
    inc     r14d
    jmp     .s1
.fin:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits