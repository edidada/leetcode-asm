; LeetCode 2033. Minimum Operations to Make a Uni-Value Grid
; int minOperationsGrid(int **grid, int gridSize, int *gridColSize, int x)
; 所有元素模 x 的余数必须相同；把每个值除以 x 后，取中位数作为目标，
; 答案就是所有数到中位数的距离之和。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, ecx = x

default rel

section .bss
align 4
uni_grid_values:
    resd 100000

section .text

; void int_sift(int *a, int start, int end)
int_sift:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r10d, dword [rdi + rcx*4]
    cmp     r8d, r10d
    jge     .place
    mov     dword [rdi + rax*4], r10d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

; void int_sort(int *a, int n)
int_sort:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 2
    jl      .done
    mov     r13d, r12d
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    int_sift
    dec     r13d
    jns     .build
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    int_sift
    dec     r13d
    jnz     .extract
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global minOperationsGrid
minOperationsGrid:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; grid
    mov     r12d, esi               ; rows
    mov     r13, rdx                ; colSize
    mov     r14d, ecx               ; x
    lea     r15, [rel uni_grid_values]
    xor     r8d, r8d                ; value count

    ; 以第一个元素模 x 的余数作为基准
    mov     rax, qword [rbx]
    mov     eax, dword [rax]
    xor     edx, edx
    div     r14d
    mov     r9d, edx                ; base remainder

    xor     ecx, ecx                ; row
.row:
    cmp     ecx, r12d
    jge     .sorted
    mov     r10, qword [rbx + rcx*8]
    mov     r11d, dword [r13 + rcx*4]
    xor     esi, esi
.col:
    cmp     esi, r11d
    jge     .next_row
    mov     eax, dword [r10 + rsi*4]
    xor     edx, edx
    div     r14d
    cmp     edx, r9d
    jne     .fail
    mov     dword [r15 + r8*4], eax
    inc     r8d
    inc     esi
    jmp     .col
.next_row:
    inc     ecx
    jmp     .row

.sorted:
    mov     r12d, r8d               ; value count
    lea     rdi, [rel uni_grid_values]
    mov     esi, r12d
    call    int_sort

    lea     rdi, [rel uni_grid_values]
    mov     ecx, r12d
    shr     ecx, 1
    mov     r13d, dword [rdi + rcx*4] ; median

    xor     r8, r8                  ; total operations (64-bit)
    xor     ecx, ecx
.sum:
    cmp     ecx, r12d
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    sub     eax, r13d
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                ; |value - median|
    movsxd  rax, eax
    add     r8, rax
    inc     ecx
    jmp     .sum
.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

.fail:
    mov     eax, -1
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
