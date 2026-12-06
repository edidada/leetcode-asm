; LeetCode 1337. The K Weakest Rows in a Matrix
; int *kWeakestRows(int **mat, int matSize, int *matColSize, int k, int *returnSize)
; 先统计每行的 1 的数量，然后做 k 轮稳定选择：
; 每轮挑选未使用行中 1 最少的一行，数量相同则下标更小者优先。
;
; System V AMD64 ABI:
;   rdi = mat, esi = matSize, rdx = matColSize, ecx = k, r8 = returnSize

default rel

section .bss
align 4
weak_counts:
    resd 1024
weak_result:
    resd 1024
weak_used:
    resb 1024

section .text
global kWeakestRows
kWeakestRows:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; mat
    mov     r12d, esi               ; matSize
    mov     r13d, ecx               ; k
    mov     r10, r8                 ; returnSize
    mov     r11, rdx                ; matColSize
    lea     r8, [rel weak_counts]
    lea     r9, [rel weak_result]
    lea     rdi, [rel weak_used]

    ; 统计每行的 1 的数量
    xor     ecx, ecx
.count_rows:
    cmp     ecx, r12d
    jge     .clear_used
    mov     rax, qword [rbx + rcx*8]
    mov     edx, dword [r11 + rcx*4]
    xor     esi, esi
    xor     r15d, r15d
.count_cols:
    cmp     esi, edx
    jge     .store_count
    cmp     dword [rax + rsi*4], 0
    je      .col_next
    inc     r15d
.col_next:
    inc     esi
    jmp     .count_cols
.store_count:
    mov     dword [r8 + rcx*4], r15d
    inc     ecx
    jmp     .count_rows

.clear_used:
    xor     ecx, ecx
.clear_loop:
    cmp     ecx, r12d
    jge     .select_start
    mov     byte [rdi + rcx], 0
    inc     ecx
    jmp     .clear_loop

.select_start:
    xor     r14d, r14d              ; 已输出的行数
.select:
    cmp     r14d, r13d
    jge     .done
    mov     r15d, -1                ; 最优行
    mov     edx, 0x7fffffff         ; 最优行的 1 数量
    xor     ecx, ecx
.scan:
    cmp     ecx, r12d
    jge     .chosen
    cmp     byte [rdi + rcx], 0
    jne     .scan_next
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, edx
    jge     .scan_next
    mov     edx, eax
    mov     r15d, ecx
.scan_next:
    inc     ecx
    jmp     .scan

.chosen:
    mov     byte [rdi + r15], 1
    mov     dword [r9 + r14*4], r15d
    inc     r14d
    jmp     .select

.done:
    mov     dword [r10], r13d
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
