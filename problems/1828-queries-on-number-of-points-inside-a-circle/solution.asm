; LeetCode 1828. Queries on Number of Points Inside a Circle
; int *countPoints(int **points, int pointsSize, int *pointsColSize,
;                  int **queries, int queriesSize, int *queriesColSize,
;                  int *returnSize)
; 对每个查询枚举所有点，比较平方距离与半径平方。返回静态数组。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize,
;                     rcx = queries, r8 = queriesSize, r9 = queriesColSize,
;                     [rsp+8] = returnSize

default rel

section .bss
align 4
points_ans:
    resd 500

section .text
global countPoints
countPoints:
    mov     r10, [rsp + 8]
    mov     [r10], r8d
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    lea     r11, [rel points_ans]
    xor     eax, eax                ; 查询下标

.qloop:
    cmp     eax, r8d
    jge     .done
    mov     r10, [rcx + rax*8]
    mov     ebx, [r10]              ; qx
    mov     ebp, [r10 + 4]          ; qy
    mov     r12d, [r10 + 8]
    imul    r12d, r12d              ; r^2
    xor     r13d, r13d              ; 圆内点数
    xor     edx, edx                ; 点下标

.jloop:
    cmp     edx, esi
    jge     .store
    mov     r10, [rdi + rdx*8]
    mov     r14d, [r10]
    sub     r14d, ebx
    imul    r14d, r14d
    mov     r15d, [r10 + 4]
    sub     r15d, ebp
    imul    r15d, r15d
    add     r14d, r15d
    cmp     r14d, r12d
    jg      .jnext
    inc     r13d
.jnext:
    inc     edx
    jmp     .jloop

.store:
    mov     [r11 + rax*4], r13d
    inc     eax
    jmp     .qloop

.done:
    mov     rax, r11
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
