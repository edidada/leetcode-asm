; LeetCode 1139. Largest 1-Bordered Square
; int largest1BorderedSquare(int** grid, int gridSize, int* gridColSize)
;
; 先做行前缀和 rp 与列前缀和 cp，任意一条横边/竖边上 1 的个数 O(1)。
; 从最大边长往下枚举，检查四条边是否全为 1，第一个命中的边长平方就是答案。

section .bss
align 4
lbs_rp: resd 10302
lbs_cp: resd 10302

section .text
global largest1BorderedSquare
largest1BorderedSquare:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel lbs_rp]
    lea     r14, [rel lbs_cp]
    mov     r15d, r12d
    inc     r15d                     ; w = n + 1

    mov     eax, r15d
    imul    eax, r15d
    mov     ecx, eax
    xor     eax, eax
    mov     rdi, r13
    rep stosd
    mov     eax, r15d
    imul    eax, r15d
    mov     ecx, eax
    xor     eax, eax
    mov     rdi, r14
    rep stosd

    xor     ebp, ebp
.rows:
    cmp     ebp, r12d
    jge     .rowsd
    xor     r8d, r8d
.cols:
    cmp     r8d, r12d
    jge     .colsd
    movsxd  rax, ebp
    mov     rdx, [rbx + rax*8]
    movsxd  rcx, r8d
    mov     r9d, [rdx + rcx*4]

    ; rp[i][j+1] = rp[i][j] + v
    mov     eax, ebp
    imul    eax, r15d
    add     eax, r8d
    movsxd  r10, eax
    mov     r11d, [r13 + r10*4]
    add     r11d, r9d
    mov     [r13 + r10*4 + 4], r11d

    ; cp[j][i+1] = cp[j][i] + v
    mov     eax, r8d
    imul    eax, r15d
    add     eax, ebp
    movsxd  r10, eax
    mov     r11d, [r14 + r10*4]
    add     r11d, r9d
    mov     [r14 + r10*4 + 4], r11d

    inc     r8d
    jmp     .cols
.colsd:
    inc     ebp
    jmp     .rows
.rowsd:

    mov     [rsp], r15d               ; 保存 w = n + 1
    mov     r15d, r12d               ; 边长 s
.sz:
    test    r15d, r15d
    jle     .zero
    xor     ebp, ebp
.bi:
    mov     eax, ebp
    add     eax, r15d
    cmp     eax, r12d
    jg      .sznext
    xor     r8d, r8d
.bj:
    mov     eax, r8d
    add     eax, r15d
    cmp     eax, r12d
    jg      .bnext

    ; 上边 rp[i][j..j+s]
    mov     eax, ebp
    imul    eax, dword [rsp]          ; 行首偏移 i*(n+1)
    mov     r9d, eax
    add     r9d, r8d
    movsxd  r10, r9d
    mov     ecx, [r13 + r10*4]
    add     r10, r15
    mov     eax, [r13 + r10*4]
    sub     eax, ecx
    mov     ecx, eax
    cmp     ecx, r15d
    jne     .bjne

    ; 下边 rp[i+s-1][j..j+s]
    mov     eax, ebp
    add     eax, r15d
    dec     eax
    imul    eax, dword [rsp]
    add     eax, r8d
    movsxd  r10, eax
    mov     ecx, [r13 + r10*4]
    add     r10, r15
    mov     eax, [r13 + r10*4]
    sub     eax, ecx
    mov     ecx, eax
    cmp     ecx, r15d
    jne     .bjne

    ; 左边 cp[j][i..i+s]
    mov     eax, r8d
    imul    eax, dword [rsp]
    add     eax, ebp
    movsxd  r10, eax
    mov     ecx, [r14 + r10*4]
    add     r10, r15
    mov     eax, [r14 + r10*4]
    sub     eax, ecx
    mov     ecx, eax
    cmp     ecx, r15d
    jne     .bjne

    ; 右边 cp[j+s-1][i..i+s]
    mov     eax, r8d
    add     eax, r15d
    dec     eax
    imul    eax, dword [rsp]
    add     eax, ebp
    movsxd  r10, eax
    mov     ecx, [r14 + r10*4]
    add     r10, r15
    mov     eax, [r14 + r10*4]
    sub     eax, ecx
    mov     ecx, eax
    cmp     ecx, r15d
    jne     .bjne

    mov     eax, r15d
    imul    eax, r15d
    jmp     .ret

.bjne:
    inc     r8d
    jmp     .bj
.bnext:
    inc     ebp
    jmp     .bi
.sznext:
    dec     r15d
    jmp     .sz
.zero:
    xor     eax, eax
.ret:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits