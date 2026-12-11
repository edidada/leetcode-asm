; LeetCode 1559. Detect Cycles in 2D Grid
; bool containsCycle(char** grid, int gridSize, int* gridColSize)
;
; 把同字符的相邻格子用并查集连起来：若两个格子已经连通又要合并，说明存在环。

section .bss
par59: resd 250005

section .text
; edi = x -> eax = root
find59:
    lea     r8, [rel par59]
    mov     eax, edi
.l:
    movsxd  rdx, eax
    mov     ecx, [r8 + rdx*4]
    cmp     ecx, eax
    je      .d
    mov     eax, ecx
    jmp     .l
.d:
    ret

; edi = a, esi = b -> eax = 1 表示成环
union59:
    push    rbx
    push    r12
    mov     r12d, esi
    call    find59
    mov     ebx, eax
    mov     edi, r12d
    call    find59
    cmp     eax, ebx
    je      .cyc
    lea     r8, [rel par59]
    movsxd  rdx, eax
    mov     [r8 + rdx*4], ebx
    xor     eax, eax
    jmp     .r
.cyc:
    mov     eax, 1
.r:
    pop     r12
    pop     rbx
    ret

global containsCycle
containsCycle:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48
    mov     rbp, rsp

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]              ; 列数
    mov     eax, r12d
    imul    eax, r13d
    mov     r14d, eax                ; 总格子数
    lea     r8, [rel par59]
    xor     ecx, ecx
.z:
    cmp     ecx, r14d
    jge     .zd
    movsxd  rax, ecx
    mov     [r8 + rax*4], ecx
    inc     ecx
    jmp     .z
.zd:
    xor     r15d, r15d               ; r
.row:
    cmp     r15d, r12d
    jge     .no
    movsxd  rax, r15d
    mov     rax, [rbx + rax*8]
    mov     [rbp], rax               ; 当前行
    mov     dword [rbp+12], 0        ; c
.col:
    mov     eax, [rbp+12]
    cmp     eax, r13d
    jge     .cold
    mov     r9, [rbp]
    movsxd  rdx, eax
    movzx   ecx, byte [r9 + rdx]
    mov     [rbp+16], ecx            ; 颜色
    mov     edx, r15d
    imul    edx, r13d
    add     edx, eax
    mov     [rbp+8], edx             ; idx
    ; 右邻
    mov     edx, eax
    inc     edx
    cmp     edx, r13d
    jge     .nor
    mov     r9, [rbp]
    movsxd  rdx, edx
    movzx   ecx, byte [r9 + rdx]
    cmp     ecx, [rbp+16]
    jne     .nor
    mov     edi, [rbp+8]
    mov     esi, edi
    inc     esi
    call    union59
    test    eax, eax
    jnz     .yes
.nor:
    ; 下邻
    mov     eax, r15d
    inc     eax
    cmp     eax, r12d
    jge     .nod
    cdqe
    mov     r9, [rbx + rax*8]
    mov     ecx, [rbp+12]
    movsxd  rdx, ecx
    movzx   ecx, byte [r9 + rdx]
    cmp     ecx, [rbp+16]
    jne     .nod
    mov     edi, [rbp+8]
    mov     esi, edi
    add     esi, r13d
    call    union59
    test    eax, eax
    jnz     .yes
.nod:
    inc     dword [rbp+12]
    jmp     .col
.cold:
    inc     r15d
    jmp     .row
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
