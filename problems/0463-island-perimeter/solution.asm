; LeetCode 463. Island Perimeter
; int islandPerimeter(int **grid, int gridSize, int *gridColSize)
;
; 每个陆地格先记 4 条边，相邻两块陆地各减去 2 条共享边。

default rel

section .text

global islandPerimeter
islandPerimeter:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, [rdx]
    xor     r15d, r15d
    xor     ebx, ebx
.row:
    cmp     ebx, r13d
    jge     .done
    xor     ebp, ebp
.col:
    cmp     ebp, r14d
    jge     .cold
    mov     rax, [r12 + rbx*8]
    cmp     dword [rax + rbp*4], 0
    je      .next
    add     r15d, 4
    test    ebx, ebx
    jz      .nu
    mov     rax, [r12 + rbx*8 - 8]
    cmp     dword [rax + rbp*4], 0
    je      .nu
    sub     r15d, 1
.nu:
    lea     eax, [rbx + 1]
    cmp     eax, r13d
    jge     .nd
    mov     rax, [r12 + rbx*8 + 8]
    cmp     dword [rax + rbp*4], 0
    je      .nd
    sub     r15d, 1
.nd:
    test    ebp, ebp
    jz      .nl
    mov     rax, [r12 + rbx*8]
    cmp     dword [rax + rbp*4 - 4], 0
    je      .nl
    sub     r15d, 1
.nl:
    lea     eax, [rbp + 1]
    cmp     eax, r14d
    jge     .next
    mov     rax, [r12 + rbx*8]
    cmp     dword [rax + rbp*4 + 4], 0
    je      .next
    sub     r15d, 1
.next:
    inc     ebp
    jmp     .col
.cold:
    inc     ebx
    jmp     .row
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
