; LeetCode 2946. Matrix Similarity After Cyclic Shifts
; bool areSimilar(int **mat, int matSize, int *matColSize, int k)
; 每一行都循环右移 k 位，若所有元素保持不变则返回 true。
; 用 (j + k % m) % m 定位移位后应比较的列。
;
; System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize, ecx = k

default rel

section .text
global areSimilar
areSimilar:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; mat
    mov     r13d, esi               ; rows
    mov     r14d, dword [rdx]       ; m = matColSize[0]

    mov     eax, ecx
    cdq
    idiv    r14d
    mov     r15d, edx               ; shift = k % m

    xor     ebx, ebx                ; i = 0
.row:
    cmp     ebx, r13d
    jge     .yes
    mov     r8, qword [r12 + rbx*8] ; row i
    xor     r9d, r9d                ; j = 0
.col:
    cmp     r9d, r14d
    jge     .next_row
    mov     eax, r9d
    add     eax, r15d
    xor     edx, edx
    div     r14d                    ; edx = (j + shift) % m
    mov     r10d, dword [r8 + r9*4]
    cmp     r10d, dword [r8 + rdx*4]
    jne     .no
    inc     r9d
    jmp     .col
.next_row:
    inc     ebx
    jmp     .row
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
