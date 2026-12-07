; LeetCode 200. Number of Islands
; int numIslands(char **grid, int rows, int cols)
; 显式栈洪水填充（原地改写网格）。
;
; System V AMD64 ABI: rdi = grid, esi = rows, edx = cols

default rel

section .bss
align 8
ni_stack:
    resd 100000

section .text
global numIslands
numIslands:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r13, rdi
    mov     r14d, esi
    mov     ebp, edx
    xor     r15d, r15d
    lea     r12, [rel ni_stack]
    xor     ebx, ebx
.i:
    cmp     ebx, r14d
    jge     .done
    mov     rax, qword [r13 + rbx * 8]
    xor     ecx, ecx
.j:
    cmp     ecx, ebp
    jge     .next_i
    cmp     byte [rax + rcx], 49
    jne     .j_next
    inc     r15d
    mov     r11d, ebx
    imul    r11d, ebp
    add     r11d, ecx
    mov     dword [r12], r11d
    mov     r10d, 1
.flood:
    test    r10d, r10d
    jz      .j_next
    dec     r10d
    mov     r11d, dword [r12 + r10 * 4]
    mov     eax, r11d
    xor     edx, edx
    div     ebp
    mov     r8d, eax
    mov     r9d, edx
    mov     rax, qword [r13 + r8 * 8]
    cmp     byte [rax + r9], 49
    jne     .flood
    mov     byte [rax + r9], 48
    test    r8d, r8d
    jz      .no_up
    mov     eax, r8d
    dec     eax
    mov     rdx, qword [r13 + rax * 8]
    cmp     byte [rdx + r9], 49
    jne     .no_up
    imul    eax, ebp
    add     eax, r9d
    mov     dword [r12 + r10 * 4], eax
    inc     r10d
.no_up:
    mov     eax, r8d
    inc     eax
    cmp     eax, r14d
    jge     .no_down
    mov     rdx, qword [r13 + rax * 8]
    cmp     byte [rdx + r9], 49
    jne     .no_down
    imul    eax, ebp
    add     eax, r9d
    mov     dword [r12 + r10 * 4], eax
    inc     r10d
.no_down:
    test    r9d, r9d
    jz      .no_left
    mov     eax, r9d
    dec     eax
    mov     rdx, qword [r13 + r8 * 8]
    cmp     byte [rdx + rax], 49
    jne     .no_left
    mov     edx, r8d
    imul    edx, ebp
    add     edx, eax
    mov     dword [r12 + r10 * 4], edx
    inc     r10d
.no_left:
    mov     eax, r9d
    inc     eax
    cmp     eax, ebp
    jge     .no_right
    mov     rdx, qword [r13 + r8 * 8]
    cmp     byte [rdx + rax], 49
    jne     .no_right
    mov     edx, r8d
    imul    edx, ebp
    add     edx, eax
    mov     dword [r12 + r10 * 4], edx
    inc     r10d
.no_right:
    jmp     .flood
.j_next:
    inc     ecx
    jmp     .j
.next_i:
    inc     ebx
    jmp     .i
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
