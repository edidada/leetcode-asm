; LeetCode 832. Flipping an Image
; int **flipAndInvertImage(int **image, int imageSize, int *imageColSize, int *returnSize, int **returnColumnSizes)
; 每行水平翻转（倒序）后取反：out[i][j] = 1 - image[i][n-1-j]。
;
; System V AMD64 ABI: rdi = image, esi = n, rdx = colSize, rcx = returnSize, r8 = returnColumnSizes

default rel

section .bss
align 8
fi_img:  resd 400
fi_rows: resq 20
fi_cols: resd 20

section .text
global flipAndInvertImage
flipAndInvertImage:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; image
    mov     r13d, esi               ; n
    mov     r14, rcx                ; returnSize
    mov     r15, r8                 ; returnColumnSizes
    lea     rbx, [rel fi_img]
    mov     [r14], r13d

    xor     ecx, ecx                ; i
.row:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     rsi, [r12 + rax*8]      ; image[i]
    movsxd  rdx, ecx
    imul    rdx, rdx, 20
    lea     r8, [rbx + rdx*4]       ; 输出行
    lea     r9, [rel fi_rows]
    movsxd  rax, ecx
    mov     [r9 + rax*8], r8
    lea     r9, [rel fi_cols]
    mov     [r9 + rax*4], r13d

    xor     edx, edx                ; j
.col:
    cmp     edx, r13d
    jge     .nextrow
    mov     eax, r13d
    dec     eax
    sub     eax, edx                ; n-1-j
    movsxd  rax, eax
    mov     r10d, [rsi + rax*4]
    xor     r10d, 1                 ; 取反
    movsxd  rax, edx
    mov     [r8 + rax*4], r10d
    inc     edx
    jmp     .col
.nextrow:
    inc     ecx
    jmp     .row
.done:
    lea     rax, [rel fi_cols]
    mov     [r15], rax
    lea     rax, [rel fi_rows]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits