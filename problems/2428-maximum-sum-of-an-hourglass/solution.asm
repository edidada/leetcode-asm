; LeetCode 2428. Maximum Sum of an Hourglass
; int maxSum(int **grid, int gridSize, int *gridColSize)
; 枚举所有 3x3 沙漏，按上三格 + 中心 + 下三格求和取最大。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 eax

default rel

section .text
global maxSum
maxSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; 行数
    mov     r14d, dword [rdx]       ; 列数
    mov     r15d, 0x80000000        ; 最大值初值 INT_MIN

    xor     ebx, ebx                ; 行下标 i
.outer:
    mov     eax, r13d
    sub     eax, 3
    cmp     ebx, eax
    jg      .done

    mov     r8, qword [r12 + rbx * 8]
    mov     r9, qword [r12 + rbx * 8 + 8]
    mov     r10, qword [r12 + rbx * 8 + 16]

    xor     ebp, ebp                ; 列下标 j
.inner:
    mov     eax, r14d
    sub     eax, 3
    cmp     ebp, eax
    jg      .next_outer

    mov     eax, dword [r8 + rbp * 4]
    add     eax, dword [r8 + rbp * 4 + 4]
    add     eax, dword [r8 + rbp * 4 + 8]
    add     eax, dword [r9 + rbp * 4 + 4]
    add     eax, dword [r10 + rbp * 4]
    add     eax, dword [r10 + rbp * 4 + 4]
    add     eax, dword [r10 + rbp * 4 + 8]

    cmp     eax, r15d
    jle     .next_inner
    mov     r15d, eax
.next_inner:
    inc     ebp
    jmp     .inner
.next_outer:
    inc     ebx
    jmp     .outer

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
