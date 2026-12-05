; LeetCode 2848. Points That Intersect With Cars
; int numberOfPoints(int **nums, int numsSize, int *numsColSize)
; 坐标范围只有 1..100，用布尔数组标记被任意区间覆盖的点，最后统计。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = numsColSize

default rel

section .bss
align 1
covered_points:
    resb 101

section .text
global numberOfPoints
numberOfPoints:
    lea     r8, [rel covered_points]

    ; 清空 0..100
    xor     eax, eax
.zero:
    cmp     eax, 101
    jge     .rows
    mov     byte [r8 + rax], 0
    inc     eax
    jmp     .zero

.rows:
    xor     r9d, r9d                ; i
.row_loop:
    cmp     r9d, esi
    jge     .count
    mov     r10, [rdi + r9*8]       ; nums[i]
    mov     ecx, dword [r10]        ; start
    mov     edx, dword [r10 + 4]    ; end
.fill:
    cmp     ecx, edx
    jg      .next_row
    mov     byte [r8 + rcx], 1
    inc     ecx
    jmp     .fill
.next_row:
    inc     r9d
    jmp     .row_loop

.count:
    xor     eax, eax                ; result
    mov     ecx, 1
.count_loop:
    cmp     ecx, 100
    jg      .done
    cmp     byte [r8 + rcx], 0
    je      .skip
    inc     eax
.skip:
    inc     ecx
    jmp     .count_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
