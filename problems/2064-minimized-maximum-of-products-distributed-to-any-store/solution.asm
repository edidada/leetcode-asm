; LeetCode 2064. Minimized Maximum of Products Distributed to Any Store
; int minimizedMaximum(int n, int* quantities, int quantitiesSize)
; 二分答案 x，判断能否让每家店最多拿到 x 件商品：
; 每种商品需要的店数为 ceil(quantity / x)，总和不超过 n 即可行。
;
; System V AMD64 ABI: edi = n, rsi = quantities, edx = quantitiesSize

default rel

section .text
global minimizedMaximum
minimizedMaximum:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12d, edi               ; n
    mov     rbx, rsi                ; quantities
    mov     r13d, edx               ; size
    xor     r14d, r14d              ; maximum quantity
    xor     ecx, ecx
.max_loop:
    cmp     ecx, r13d
    jge     .search_init
    mov     eax, dword [rbx + rcx*4]
    cmp     eax, r14d
    jle     .max_next
    mov     r14d, eax
.max_next:
    inc     ecx
    jmp     .max_loop

.search_init:
    mov     r8d, 1                  ; lo
    mov     r9d, r14d               ; hi
.bs_loop:
    cmp     r8d, r9d
    jge     .bs_done
    mov     r10d, r8d
    add     r10d, r9d
    shr     r10d, 1                 ; mid
    xor     r14, r14                ; stores needed
    xor     ecx, ecx
.check_loop:
    cmp     ecx, r13d
    jge     .check_done
    mov     eax, dword [rbx + rcx*4]
    lea     eax, [rax + r10 - 1]
    xor     edx, edx
    div     r10d
    add     r14, rax
    cmp     r14, r12
    jg      .too_many
    inc     ecx
    jmp     .check_loop
.check_done:
    mov     r9d, r10d               ; hi = mid
    jmp     .bs_loop
.too_many:
    lea     r8d, [r10 + 1]          ; lo = mid + 1
    jmp     .bs_loop

.bs_done:
    mov     eax, r8d
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
