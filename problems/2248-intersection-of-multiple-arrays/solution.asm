; LeetCode 2248. Intersection of Multiple Arrays
; int *intersectionMulti(int **nums, int numsSize, int *numsColSize, int *returnSize)
; 统计 1..1000 中每个值出现在多少个数组里，出现次数等于数组个数的值
; 即属于所有数组的交集，按升序写入静态结果数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = numsColSize, rcx = returnSize

default rel

section .bss
align 4
intersection_counts:
    resd 1001
intersection_result:
    resd 1001

section .text
global intersectionMulti
intersectionMulti:
    push    rbx
    push    r12
    push    r13

    mov     r10, rcx                ; returnSize 指针
    lea     r8, [rel intersection_counts]
    lea     r9, [rel intersection_result]
    mov     r12, rdx                ; 每行的列数数组
    xor     r11d, r11d              ; 结果个数

    xor     ecx, ecx
.zero:
    cmp     ecx, 1001
    jge     .rows
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.rows:
    xor     ebx, ebx                ; 行下标
.row_loop:
    cmp     ebx, esi
    jge     .scan
    mov     rdx, qword [rdi + rbx*8]
    mov     ecx, dword [r12 + rbx*4]
    xor     eax, eax                ; 列下标
.col_loop:
    cmp     eax, ecx
    jge     .next_row
    mov     r13d, dword [rdx + rax*4]
    inc     dword [r8 + r13*4]
    inc     eax
    jmp     .col_loop
.next_row:
    inc     ebx
    jmp     .row_loop

.scan:
    mov     ecx, 1
.scan_loop:
    cmp     ecx, 1000
    jg      .done
    cmp     dword [r8 + rcx*4], esi
    jne     .scan_next
    mov     dword [r9 + r11*4], ecx
    inc     r11d
.scan_next:
    inc     ecx
    jmp     .scan_loop

.done:
    mov     dword [r10], r11d
    mov     rax, r9
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
