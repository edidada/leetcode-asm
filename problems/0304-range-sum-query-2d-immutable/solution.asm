; 304. Range Sum Query 2D - Immutable
; 结构体：{ int *pre; int w; } —— pre 0、w 8
; 二维前缀和：pre 大小 (m+1)*(n+1)，w = n + 1。
; sumRegion(r1,c1,r2,c2) = pre[r2+1][c2+1] - pre[r1][c2+1] - pre[r2+1][c1] + pre[r1][c1]
section .text
global numMatrixCreate
global numMatrixSumRegion

extern malloc
extern memset

; NumMatrix *numMatrixCreate(int **matrix, int matrixSize, int *matrixColSize)
numMatrixCreate:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi                 ; matrix
    mov r13d, esi                ; m
    mov r14, rdx                 ; colSize
    mov r15d, [r14]              ; n
    inc r15d                     ; w = n + 1

    mov edi, 16
    call malloc wrt ..plt
    mov rbx, rax                 ; 结构体
    mov [rbx + 8], r15d          ; w

    mov eax, r13d
    inc eax
    imul eax, r15d               ; (m+1) * w
    mov edi, eax
    shl edi, 2
    call malloc wrt ..plt
    mov [rbx], rax               ; pre
    mov rdi, rax
    xor esi, esi
    mov eax, r13d
    inc eax
    imul eax, r15d
    shl eax, 2
    mov edx, eax
    call memset wrt ..plt

    ; 填表：i = 1..m, j = 1..n
    mov r8, [rbx]                ; pre
    mov r9d, 1                   ; i
.outer:
    cmp r9d, r13d
    jg .done
    mov eax, r9d
    dec eax
    mov rsi, [r12 + rax * 8]     ; matrix[i-1]
    mov r10d, 1                  ; j
.inner:
    cmp r10d, r15d
    jge .next_i
    mov eax, r10d
    dec eax
    mov edx, [rsi + rax * 4]     ; a[i-1][j-1]
    mov ecx, r9d
    dec ecx
    imul ecx, r15d
    add ecx, r10d
    add edx, [r8 + rcx * 4]      ; + pre[i-1][j]
    mov ecx, r9d
    imul ecx, r15d
    add ecx, r10d
    dec ecx
    add edx, [r8 + rcx * 4]      ; + pre[i][j-1]
    mov ecx, r9d
    dec ecx
    imul ecx, r15d
    add ecx, r10d
    dec ecx
    sub edx, [r8 + rcx * 4]      ; - pre[i-1][j-1]
    mov ecx, r9d
    imul ecx, r15d
    add ecx, r10d
    mov [r8 + rcx * 4], edx
    inc r10d
    jmp .inner
.next_i:
    inc r9d
    jmp .outer
.done:
    mov rax, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; int numMatrixSumRegion(NumMatrix *obj, int row1, int col1, int row2, int col2)
numMatrixSumRegion:
    mov r9, [rdi]                ; pre
    mov r10d, [rdi + 8]          ; w
    inc ecx                      ; r2 + 1
    inc r8d                      ; c2 + 1
    mov eax, ecx
    imul eax, r10d
    add eax, r8d
    mov r11d, [r9 + rax * 4]     ; pre[r2+1][c2+1]
    mov eax, esi
    imul eax, r10d
    add eax, r8d
    sub r11d, [r9 + rax * 4]     ; - pre[r1][c2+1]
    mov eax, ecx
    imul eax, r10d
    add eax, edx
    sub r11d, [r9 + rax * 4]     ; - pre[r2+1][c1]
    mov eax, esi
    imul eax, r10d
    add eax, edx
    add r11d, [r9 + rax * 4]     ; + pre[r1][c1]
    mov eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits