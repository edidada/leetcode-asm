; LeetCode 2201. Count Artifacts That Can Be Extracted
; int digArtifacts(int n, int **artifacts, int artifactsSize,
;                  int *artifactsColSize, int **dig, int digSize,
;                  int *digColSize)
; 在 (n+1)x(n+1) 的静态网格上标记被挖开的格子，做二维前缀和，
; 然后对每个矩形判断其中被挖格子数是否等于矩形面积。
;
; System V AMD64 ABI: edi = n, rsi = artifacts, edx = artifactsSize,
;   rcx = artifactsColSize, r8 = dig, r9d = digSize, [rsp+8] = digColSize

default rel

%define GRID_W 1001

section .bss
align 4
art_prefix: resd GRID_W * GRID_W

section .text
global digArtifacts
digArtifacts:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     ebx, edi                ; W = n + 1
    inc     ebx
    mov     r12, rsi                ; artifacts
    mov     r13, r8                 ; dig
    mov     dword [rsp], edx        ; artifactsSize
    mov     dword [rsp + 4], edi    ; n
    mov     r15d, r9d               ; digSize

    ; 清空网格
    lea     rdi, [rel art_prefix]
    mov     eax, ebx
    imul    eax, ebx
    mov     ecx, eax
    xor     eax, eax
    rep stosd

    ; 标记被挖的格子（前缀和下标从 1 开始，所以 +1）
    xor     ebp, ebp
.dig_loop:
    cmp     ebp, r15d
    jge     .dig_done
    mov     rax, qword [r13 + rbp*8]
    mov     ecx, dword [rax]        ; r
    mov     edx, dword [rax + 4]    ; c
    inc     ecx
    inc     edx
    movsxd  rcx, ecx
    imul    rcx, rbx
    movsxd  rdx, edx
    add     rcx, rdx
    lea     rax, [rel art_prefix]
    mov     dword [rax + rcx*4], 1
    inc     ebp
    jmp     .dig_loop
.dig_done:

    ; 二维前缀和
    mov     ebp, 1
.pi:
    cmp     ebp, dword [rsp + 4]
    jg      .pi_done
    mov     r10d, 1
.pj:
    cmp     r10d, dword [rsp + 4]
    jg      .pj_done
    movsxd  rcx, ebp
    imul    rcx, rbx
    movsxd  rdx, r10d
    add     rcx, rdx                ; idx
    lea     rdi, [rel art_prefix]
    mov     eax, dword [rdi + rcx*4]
    mov     r8, rcx
    sub     r8, rbx                 ; up
    add     eax, dword [rdi + r8*4]
    mov     r9, rcx
    dec     r9                      ; left
    add     eax, dword [rdi + r9*4]
    mov     r9, r8
    dec     r9                      ; up-left
    sub     eax, dword [rdi + r9*4]
    mov     dword [rdi + rcx*4], eax
    inc     r10d
    jmp     .pj
.pj_done:
    inc     ebp
    jmp     .pi
.pi_done:

    ; 逐个 artifact 判断
    lea     r15, [rel art_prefix]
    xor     ebp, ebp                ; 序号
    xor     r14d, r14d              ; 答案
.art:
    cmp     ebp, dword [rsp]
    jge     .art_done
    mov     rax, qword [r12 + rbp*8]
    mov     ecx, dword [rax]        ; r1
    mov     edx, dword [rax + 4]    ; c1
    mov     r8d, dword [rax + 8]    ; r2
    mov     r9d, dword [rax + 12]   ; c2

    inc     r8d                     ; i2 = r2 + 1
    inc     r9d                     ; j2 = c2 + 1

    movsxd  rax, ecx
    imul    rax, rbx                ; r1 * W
    movsxd  rsi, r8d
    imul    rsi, rbx
    movsxd  rdi, r9d
    add     rsi, rdi                ; A = i2*W + j2
    add     rdi, rax                ; B = r1*W + j2
    movsxd  r10, edx                ; c1
    mov     r11, r10
    add     r11, rax                ; D = r1*W + c1
    movsxd  rdx, r8d
    imul    rdx, rbx
    add     rdx, r10                ; C = i2*W + c1

    mov     eax, dword [r15 + rsi*4]
    sub     eax, dword [r15 + rdi*4]
    sub     eax, dword [r15 + rdx*4]
    add     eax, dword [r15 + r11*4]

    sub     r8d, ecx                ; 高
    sub     r9d, r10d               ; 宽
    imul    r8d, r9d
    cmp     eax, r8d
    jne     .next_art
    inc     r14d
.next_art:
    inc     ebp
    jmp     .art

.art_done:
    mov     eax, r14d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
