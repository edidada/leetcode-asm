; LeetCode 1626. Best Team With No Conflicts
; int bestTeamScore(int* scores, int scoresSize, int* ages, int agesSize)
;
; 按 (年龄, 分数) 升序排序后，对分数做最长不降子序列加权和 DP。

section .bss
sc26:  resd 1005
ag26:  resd 1005
dp26:  resd 1005
ord26: resd 1005

section .text
global bestTeamScore
bestTeamScore:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; scores
    mov     r12d, esi                ; n
    mov     r13, rdx                 ; ages
    ; 简单插入排序（n <= 1000）
    lea     r14, [rel sc26]
    lea     r15, [rel ag26]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    movsxd  rdx, ecx
    mov     [r14 + rdx*4], eax
    movsxd  rax, ecx
    mov     eax, [r13 + rax*4]
    mov     [r15 + rdx*4], eax
    inc     ecx
    jmp     .cp
.cpd:
    mov     ecx, 1
.ins:
    cmp     ecx, r12d
    jge     .insd
    movsxd  rax, ecx
    mov     r8d, [r14 + rax*4]       ; key score
    mov     r9d, [r15 + rax*4]       ; key age
    mov     r10d, ecx
    dec     r10d
.sh:
    test    r10d, r10d
    js      .shd
    movsxd  rdx, r10d
    mov     eax, [r15 + rdx*4]       ; age
    cmp     eax, r9d
    jg      .move
    jl      .shd
    mov     eax, [r14 + rdx*4]       ; score
    cmp     eax, r8d
    jle     .shd
.move:
    movsxd  rdx, r10d
    mov     eax, [r14 + rdx*4]
    mov     r11d, r10d
    inc     r11d
    movsxd  r11, r11d
    mov     [r14 + r11*4], eax
    mov     eax, [r15 + rdx*4]
    mov     [r15 + r11*4], eax
    dec     r10d
    jmp     .sh
.shd:
    mov     r11d, r10d
    inc     r11d
    movsxd  r11, r11d
    mov     [r14 + r11*4], r8d
    mov     [r15 + r11*4], r9d
    inc     ecx
    jmp     .ins
.insd:
    ; DP
    xor     r8d, r8d                 ; 答案
    xor     ecx, ecx
.i:
    cmp     ecx, r12d
    jge     .id
    movsxd  rax, ecx
    mov     r9d, [r14 + rax*4]       ; 当前分数
    xor     r10d, r10d               ; 最优前置和
    xor     edx, edx
.j:
    cmp     edx, ecx
    jge     .jd
    movsxd  rax, edx
    mov     eax, [r14 + rax*4]
    cmp     eax, r9d
    jg      .jn
    lea     rax, [rel dp26]
    movsxd  r11, edx
    mov     eax, [rax + r11*4]
    cmp     eax, r10d
    jle     .jn
    mov     r10d, eax
.jn:
    inc     edx
    jmp     .j
.jd:
    add     r10d, r9d
    lea     rax, [rel dp26]
    movsxd  r11, ecx
    mov     [rax + r11*4], r10d
    cmp     r10d, r8d
    jle     .nx
    mov     r8d, r10d
.nx:
    inc     ecx
    jmp     .i
.id:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
