; LeetCode 766. Toeplitz Matrix
; bool isToeplitzMatrix(int **matrix, int matrixSize, int *matrixColSize)
; 检查每个元素是否等于左上角相邻元素。
;
; System V AMD64 ABI: rdi = matrix, esi = rows, rdx = matrixColSize, 返回值 al

default rel

section .text
global isToeplitzMatrix
isToeplitzMatrix:
    xor     ecx, ecx                ; row

.outer:
    cmp     ecx, esi
    jge     .true
    test    ecx, ecx
    jz      .next_row

    mov     r8, qword [rdi + rcx*8]     ; current row
    mov     r9, qword [rdi + rcx*8 - 8] ; previous row
    mov     r10d, dword [rdx + rcx*4]   ; column count
    mov     r11d, 1                     ; column

.inner:
    cmp     r11d, r10d
    jge     .next_row
    mov     eax, dword [r8 + r11*4]
    cmp     eax, dword [r9 + r11*4 - 4]
    jne     .false
    inc     r11d
    jmp     .inner

.next_row:
    inc     ecx
    jmp     .outer

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
