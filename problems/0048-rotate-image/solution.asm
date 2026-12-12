; LeetCode 48. Rotate Image
; void rotate(int **matrix, int matrixSize, int *matrixColSize)
;
; 顺时针 90 度 = 先沿主对角线转置，再逐行左右反转。
; 原地完成，O(n^2) 时间、O(1) 额外空间。
;
; System V AMD64 ABI: rdi = matrix, esi = n

default rel

section .text

global rotate
rotate:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r13, rdi                ; matrix
    mov     r12d, esi               ; n

    ; ---- 转置：只处理 j > i ----
    xor     r14d, r14d              ; i
.ti:
    cmp     r14d, r12d
    jge     .ti_done
    movsxd  rax, r14d
    mov     rbx, [r13 + rax*8]      ; row_i
    mov     r15d, r14d
    inc     r15d                    ; j = i + 1
.tj:
    cmp     r15d, r12d
    jge     .tj_done
    movsxd  rax, r14d
    movsxd  rcx, r15d
    mov     edx, [rbx + rcx*4]      ; row_i[j]
    mov     r8, [r13 + rcx*8]       ; row_j
    mov     r9d, [r8 + rax*4]       ; row_j[i]
    mov     [rbx + rcx*4], r9d
    mov     [r8 + rax*4], edx
    inc     r15d
    jmp     .tj
.tj_done:
    inc     r14d
    jmp     .ti
.ti_done:

    ; ---- 每行左右反转 ----
    xor     r14d, r14d              ; i
.ri:
    cmp     r14d, r12d
    jge     .ri_done
    movsxd  rax, r14d
    mov     rbx, [r13 + rax*8]
    xor     r15d, r15d              ; l
    mov     edx, r12d
    dec     edx                     ; r = n - 1
.rj:
    cmp     r15d, edx
    jge     .rj_done
    movsxd  rcx, r15d
    movsxd  rax, edx
    mov     r8d, [rbx + rcx*4]
    mov     r9d, [rbx + rax*4]
    mov     [rbx + rcx*4], r9d
    mov     [rbx + rax*4], r8d
    inc     r15d
    dec     edx
    jmp     .rj
.rj_done:
    inc     r14d
    jmp     .ri
.ri_done:

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
