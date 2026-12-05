; LeetCode 2965. Find Missing and Repeated Values
; int *findMissingAndRepeatedValues(int **grid, int gridSize,
;                                  int *gridColSize, int *returnSize)
; n x n 的网格本应包含 1..n^2 各一次。统计每个数字出现次数，
; 出现 2 次的是重复值，出现 0 次的是缺失值。
; 返回静态数组 [repeated, missing]，returnSize = 2。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
;                      rcx = returnSize

default rel

section .bss
align 4
missing_repeated_counts:
    resd 10001
missing_repeated_result:
    resd 2

section .text
global findMissingAndRepeatedValues
findMissingAndRepeatedValues:
    mov     r11, rcx                ; returnSize
    mov     r9d, esi
    imul    r9d, r9d                ; total = n * n
    lea     r8, [rel missing_repeated_counts]

    ; 清空计数数组 1..total
    mov     eax, 1
.zero:
    cmp     eax, r9d
    jg      .rows
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.rows:
    xor     r10d, r10d              ; row
.row_loop:
    cmp     r10d, esi
    jge     .scan
    mov     rax, [rdi + r10*8]
    xor     ecx, ecx                ; col
.col_loop:
    cmp     ecx, esi
    jge     .next_row
    mov     edx, dword [rax + rcx*4]
    inc     dword [r8 + rdx*4]
    inc     ecx
    jmp     .col_loop
.next_row:
    inc     r10d
    jmp     .row_loop

.scan:
    lea     r9, [rel missing_repeated_result]
    xor     ecx, ecx                ; repeated
    xor     edx, edx                ; missing
    mov     eax, 1
    mov     r10d, esi
    imul    r10d, r10d              ; total
.scan_loop:
    cmp     eax, r10d
    jg      .done
    cmp     dword [r8 + rax*4], 2
    jne     .not_repeated
    mov     ecx, eax
.not_repeated:
    cmp     dword [r8 + rax*4], 0
    jne     .scan_next
    mov     edx, eax
.scan_next:
    inc     eax
    jmp     .scan_loop

.done:
    mov     dword [r9], ecx
    mov     dword [r9 + 4], edx
    mov     dword [r11], 2
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
