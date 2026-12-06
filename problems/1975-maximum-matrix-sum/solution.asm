; LeetCode 1975. Maximum Matrix Sum
; long long maxMatrixSum(int **matrix, int matrixSize, int *matrixColSize)
; 统计负数个数与最小绝对值：负数个数为偶数时答案取绝对值之和，
; 为奇数时再减去两倍的最小绝对值。
;
; System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize

default rel

section .text
global maxMatrixSum
maxMatrixSum:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12, rdi                ; matrix
    mov     r13d, esi               ; matrixSize
    mov     r14, rdx                ; matrixColSize
    xor     r8, r8                  ; abs sum (64-bit)
    xor     r9d, r9d                ; negative count
    mov     r10d, 0x7fffffff        ; min abs value
    xor     ecx, ecx                ; row

.row_loop:
    cmp     ecx, r13d
    jge     .finish
    mov     r11, qword [r12 + rcx*8]
    mov     eax, dword [r14 + rcx*4] ; columns in this row
    xor     ebx, ebx                ; column

.col_loop:
    cmp     ebx, eax
    jge     .next_row
    mov     edi, dword [r11 + rbx*4]
    test    edi, edi
    jns     .abs_ready
    inc     r9d
    neg     edi
.abs_ready:
    cmp     edi, r10d
    jge     .add_sum
    mov     r10d, edi
.add_sum:
    movsxd  rsi, edi
    add     r8, rsi
    inc     ebx
    jmp     .col_loop

.next_row:
    inc     ecx
    jmp     .row_loop

.finish:
    test    r9d, 1
    jz      .done
    movsxd  rax, r10d
    add     rax, rax
    sub     r8, rax
.done:
    mov     rax, r8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
