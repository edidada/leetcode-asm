; LeetCode 2545. Sort the Students by Their Kth Score
; int **sortTheStudents(int **score, int scoreSize, int *scoreColSize, int k,
;                       int *returnSize, int **returnColumnSizes)
; 按第 k 列分数降序排列行，直接对行指针做插入排序。
;
; System V AMD64 ABI: rdi = score, esi = m, rdx = colSize, ecx = k,
;                     r8 = returnSize, r9 = returnColumnSizes

default rel

%define MMAX 500

section .bss
align 8
st_rows: resq MMAX
st_cols: resq 1

section .text
global sortTheStudents
sortTheStudents:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; score
    mov     r13d, esi               ; m
    mov     r14d, ecx               ; k
    mov     r15, r8                 ; returnSize
    mov     rbx, r9                 ; returnColumnSizes
    mov     [rel st_cols], rdx      ; 保存 colSize
    lea     rbp, [rel st_rows]

    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .sortinit
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    mov     [rbp + rax*8], rdx
    inc     ecx
    jmp     .copy

.sortinit:
    mov     r8d, 1                  ; i
.sortout:
    cmp     r8d, r13d
    jge     .done
    movsxd  rax, r8d
    mov     r9, [rbp + rax*8]       ; 待插入行
    movsxd  rax, r14d
    mov     r10d, [r9 + rax*4]      ; 该行第 k 列分数
    mov     ecx, r8d
.shift:
    test    ecx, ecx
    jle     .place
    movsxd  rax, ecx
    mov     r11, [rbp + rax*8 - 8]
    movsxd  rdx, r14d
    mov     edi, [r11 + rdx*4]
    cmp     edi, r10d
    jge     .place
    mov     [rbp + rax*8], r11
    dec     ecx
    jmp     .shift
.place:
    movsxd  rax, ecx
    mov     [rbp + rax*8], r9
    inc     r8d
    jmp     .sortout

.done:
    mov     [r15], r13d
    mov     rax, [rel st_cols]
    mov     [rbx], rax
    lea     rax, [rel st_rows]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits