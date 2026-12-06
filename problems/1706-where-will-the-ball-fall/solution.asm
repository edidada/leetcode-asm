; LeetCode 1706. Where Will the Ball Fall
; int *findBall(int **grid, int gridSize, int *gridColSize, int *returnSize)
; 对每一列的小球逐行模拟：遇到 1 需右侧也是 1，遇到 -1 需左侧也是 -1，
; 否则卡住。成功到达底部时记录最终列号。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
;                     rcx = returnSize

default rel

section .bss
align 4
ball_result:
    resd 100

section .text
global findBall
findBall:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; gridSize
    mov     r14d, dword [rdx]       ; 列数
    mov     rbp, rcx                ; returnSize
    lea     r15, [rel ball_result]
    mov     dword [rbp], r14d

    xor     ebx, ebx                ; 起始列
.colloop:
    cmp     ebx, r14d
    jge     .done

    xor     r8d, r8d                ; 当前行
    mov     r9d, ebx                ; 当前列

.rowloop:
    cmp     r8d, r13d
    jge     .success

    mov     rax, [r12 + r8*8]
    mov     edx, dword [rax + r9*4]

    cmp     edx, 1
    je      .right
    cmp     edx, -1
    jne     .fail

    ; 向左：必须不是最左列，且左侧格子也是 -1
    test    r9d, r9d
    jle     .fail
    mov     r10d, r9d
    dec     r10d
    mov     ecx, dword [rax + r10*4]
    cmp     ecx, -1
    jne     .fail
    mov     r9d, r10d
    inc     r8d
    jmp     .rowloop

.right:
    ; 向右：必须不是最右列，且右侧格子也是 1
    mov     r10d, r9d
    inc     r10d
    cmp     r10d, r14d
    jge     .fail
    mov     ecx, dword [rax + r10*4]
    cmp     ecx, 1
    jne     .fail
    mov     r9d, r10d
    inc     r8d
    jmp     .rowloop

.success:
    mov     dword [r15 + rbx*4], r9d
    jmp     .nextcol
.fail:
    mov     dword [r15 + rbx*4], -1

.nextcol:
    inc     ebx
    jmp     .colloop

.done:
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
