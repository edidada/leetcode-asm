; LeetCode 1039. Minimum Score Triangulation of Polygon
; int minScoreTriangulation(int* values, int valuesSize)
;
; 区间 DP：dp[i][j] 表示多边形顶点 i..j 三角剖分的最小得分。
; dp[i][j] = min over k in (i,j) { dp[i][k] + dp[k][j] + v[i]*v[k]*v[j] }

section .bss
align 4
tri_dp: resd 2601

section .text
global minScoreTriangulation
minScoreTriangulation:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 3
    jge     .go
    xor     eax, eax
    jmp     .out
.go:
    lea     rdi, [rel tri_dp]
    xor     eax, eax
    mov     ecx, 2601
    rep stosd

    mov     r13d, 2
.len:
    cmp     r13d, r12d
    jge     .lend
    xor     r14d, r14d
.i:
    mov     eax, r12d
    dec     eax
    sub     eax, r13d
    cmp     r14d, eax
    jg      .id
    mov     eax, r14d
    add     eax, r13d
    mov     [rsp + 0], eax
    mov     r15d, 2000000000
    mov     ecx, r14d
    inc     ecx
.k:
    cmp     ecx, [rsp + 0]
    jge     .kd
    mov     eax, r14d
    imul    eax, 51
    add     eax, ecx
    movsxd  rax, eax
    lea     r9, [rel tri_dp]
    mov     r10d, [r9 + rax*4]
    mov     eax, ecx
    imul    eax, 51
    add     eax, [rsp + 0]
    movsxd  rax, eax
    mov     r11d, [r9 + rax*4]
    add     r10d, r11d
    movsxd  rax, r14d
    movsxd  rdx, ecx
    mov     r8d, [rbx + rax*4]
    mov     r11d, [rbx + rdx*4]
    imul    r8d, r11d
    mov     edx, [rsp + 0]
    movsxd  rdx, edx
    mov     r11d, [rbx + rdx*4]
    imul    r8d, r11d
    add     r10d, r8d
    cmp     r10d, r15d
    jge     .kn
    mov     r15d, r10d
.kn:
    inc     ecx
    jmp     .k
.kd:
    mov     eax, r14d
    imul    eax, 51
    add     eax, [rsp + 0]
    movsxd  rax, eax
    lea     r9, [rel tri_dp]
    mov     [r9 + rax*4], r15d
    inc     r14d
    jmp     .i
.id:
    inc     r13d
    jmp     .len
.lend:
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    lea     r9, [rel tri_dp]
    mov     eax, [r9 + rax*4]
.out:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits