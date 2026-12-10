; LeetCode 1368. Minimum Cost to Make at Least One Valid Path in a Grid
; int minCost(int** grid, int gridSize, int* gridColSize)
;
; 0-1 BFS：沿箭头方向走代价 0，改箭头代价 1，双端队列维护。

%macro NBR 3
    mov     eax, r14d
    add     eax, %1
    mov     ecx, r15d
    add     ecx, %2
    cmp     eax, 0
    jl      %%sk
    cmp     eax, r12d
    jge     %%sk
    cmp     ecx, 0
    jl      %%sk
    cmp     ecx, r13d
    jge     %%sk
    mov     edi, eax
    imul    edi, r13d
    add     edi, ecx
    movsxd  rdi, edi
    mov     r8d, 1
    cmp     dword [rsp+8], %3
    jne     %%c1
    xor     r8d, r8d
%%c1:
    lea     edx, [r11 + r8]
    cmp     edx, [rsi + rdi*4]
    jge     %%sk
    mov     [rsi + rdi*4], edx
    test    r8d, r8d
    jnz     %%bk
    dec     r9d
    mov     eax, r9d
    and     eax, 65535
    mov     r8, [rsp+16]
    mov     [r8 + rax*4], edi
    jmp     %%sk
%%bk:
    mov     eax, r10d
    and     eax, 65535
    mov     r8, [rsp+16]
    mov     [r8 + rax*4], edi
    inc     r10d
%%sk:
%endmacro

section .bss
align 16
dist68: resd 10005
dq68:   resd 65536

section .text
global minCost
minCost:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]

    lea     rdi, [rel dist68]
    mov     ecx, 10005
    mov     eax, 0x3FFFFFFF
    rep stosd
    lea     rsi, [rel dist68]
    mov     dword [rsi], 0

    lea     rax, [rel dq68]
    mov     [rsp+16], rax
    mov     r9d, 32768
    mov     r10d, 32768
    mov     dword [rax + r9*4], 0
    inc     r10d

.loop:
    cmp     r9d, r10d
    je      .done
    mov     eax, r9d
    and     eax, 65535
    mov     r8, [rsp+16]
    movsxd  rax, dword [r8 + rax*4]
    inc     r9d
    mov     r11d, [rsi + rax*4]
    xor     edx, edx
    mov     ecx, r13d
    div     ecx
    mov     r14d, eax
    mov     r15d, edx
    mov     rax, [rbx + r14*8]
    movsxd  rcx, r15d
    mov     eax, [rax + rcx*4]
    mov     [rsp+8], eax

    NBR 0, 1, 1
    NBR 0, -1, 2
    NBR 1, 0, 3
    NBR -1, 0, 4
    jmp     .loop

.done:
    mov     eax, r12d
    dec     eax
    imul    eax, r13d
    add     eax, r13d
    dec     eax
    movsxd  rax, eax
    mov     eax, [rsi + rax*4]
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits