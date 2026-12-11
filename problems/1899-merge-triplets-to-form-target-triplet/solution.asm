; LeetCode 1899. Merge Triplets to Form Target Triplet
; bool mergeTriplets(int** triplets, int tripletsSize, int* tripletsColSize, int* target, int targetSize)
;
; 只允许用到不超过 target 对应分量的三元组；标记三个分量是否都能被凑出来。

section .text
global mergeTriplets
mergeTriplets:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; triplets
    mov     r12d, esi                ; n
    mov     r13, rcx                 ; target
    xor     r14d, r14d               ; 位掩码：1/2/4 表示对应分量命中
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .ld
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]       ; 行指针
    movsxd  r8, dword [rdx]          ; a
    movsxd  r9, dword [rdx + 4]      ; b
    movsxd  r10, dword [rdx + 8]     ; c
    movsxd  r11, dword [r13]         ; ta
    cmp     r8, r11
    jg      .n
    movsxd  r11, dword [r13 + 4]     ; tb
    cmp     r9, r11
    jg      .n
    movsxd  r11, dword [r13 + 8]     ; tc
    cmp     r10, r11
    jg      .n
    movsxd  r11, dword [r13]
    cmp     r8, r11
    jne     .b
    or      r14d, 1
.b:
    movsxd  r11, dword [r13 + 4]
    cmp     r9, r11
    jne     .c
    or      r14d, 2
.c:
    movsxd  r11, dword [r13 + 8]
    cmp     r10, r11
    jne     .n
    or      r14d, 4
.n:
    inc     ecx
    jmp     .l
.ld:
    xor     eax, eax
    cmp     r14d, 7
    jne     .ret
    mov     eax, 1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
