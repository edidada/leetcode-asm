; LeetCode 892. Surface Area of 3D Shapes
; int surfaceArea(int** grid, int gridSize, int* gridColSize)
;
; 每个高 h 的柱子贡献 2 + 4h，再减去与右/下邻居贴合被遮住的面 2*min(h1,h2)。

section .text
global surfaceArea
surfaceArea:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi          ; n
    mov     r13d, [rdx]        ; n
    xor     r14d, r14d         ; 面积
    xor     r15d, r15d         ; 行
.row:
    cmp     r15d, r12d
    jge     .done
    xor     ebp, ebp           ; 列
.col:
    cmp     ebp, r13d
    jge     .rowd
    movsxd  rax, r15d
    mov     rsi, [rbx + rax*8]
    movsxd  rax, ebp
    mov     edx, [rsi + rax*4]  ; h
    test    edx, edx
    jz      .next
    lea     eax, [rdx*4 + 2]
    add     r14d, eax
    ; 与右侧邻居
    mov     ecx, ebp
    inc     ecx
    cmp     ecx, r13d
    jge     .nodown
    movsxd  rax, r15d
    mov     rsi, [rbx + rax*8]
    movsxd  rax, ecx
    mov     eax, [rsi + rax*4]
    cmp     eax, edx
    jle     .rmin
    mov     eax, edx
.rmin:
    add     eax, eax
    sub     r14d, eax
.nodown:
    ; 与下方邻居
    mov     ecx, r15d
    inc     ecx
    cmp     ecx, r12d
    jge     .next
    movsxd  rax, ecx
    mov     rsi, [rbx + rax*8]
    movsxd  rax, ebp
    mov     eax, [rsi + rax*4]
    cmp     eax, edx
    jle     .dmin
    mov     eax, edx
.dmin:
    add     eax, eax
    sub     r14d, eax
.next:
    inc     ebp
    jmp     .col
.rowd:
    inc     r15d
    jmp     .row
.done:
    mov     eax, r14d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits