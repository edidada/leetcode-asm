; LeetCode 4137. Sort Array Using Prefix Reversals II
; int sortArray(int *nums, int n, int *pre, int preSize, int *cost, int costSize)
;
; n <= 8，状态数最多 8! = 40320：把排列用 Lehmer code 编码成 0..n!-1，
; 以「排列排名」为结点跑 Dijkstra；每个状态按 pre 里的前缀长度扩展，
; 边权为对应 cost。堆用两个并行数组存 (dist, rank)，比较时先 dist 后 rank。
;
; System V AMD64: rdi = nums, esi = n, rdx = pre, ecx = preSize,
;                 r8 = cost, r9 = costSize

default rel

%define MAXST 40320
%define HEAPCAP 400000
%define INF 0x3fffffffffffffff

section .bss
align 8
fact: resq 12
dist: resq MAXST
hd:   resq HEAPCAP
hr:   resq HEAPCAP
pb:   resb 16
qb:   resb 16
av:   resb 16

section .text

; long long enc_perm(const unsigned char *p, int n) —— 字典序排名
enc_perm:
    xor     eax, eax
    xor     r8d, r8d
.en1:
    cmp     r8d, esi
    jge     .en9
    movsxd  r9, r8d
    movzx   r10d, byte [rdi + r9]
    xor     r11d, r11d
    mov     ecx, r8d
    inc     ecx
.en2:
    cmp     ecx, esi
    jge     .en3
    movsxd  rdx, ecx
    movzx   edx, byte [rdi + rdx]
    cmp     edx, r10d
    jge     .en4
    inc     r11d
.en4:
    inc     ecx
    jmp     .en2
.en3:
    mov     edx, esi
    dec     edx
    sub     edx, r8d
    movsxd  rdx, edx
    lea     rcx, [rel fact]
    mov     rcx, qword [rcx + rdx*8]
    imul    r11, rcx
    add     rax, r11
    inc     r8d
    jmp     .en1
.en9:
    ret

; void dec_perm(int rank, int n, unsigned char *out)
dec_perm:
    mov     r8d, edi
    lea     rdi, [rel av]
    mov     r9, rdx
    xor     ecx, ecx
.de1:
    cmp     ecx, esi
    jge     .de2
    movsxd  rax, ecx
    mov     byte [rdi + rax], cl
    inc     ecx
    jmp     .de1
.de2:
    xor     r10d, r10d
.de3:
    cmp     r10d, esi
    jge     .de9
    mov     eax, esi
    dec     eax
    sub     eax, r10d
    movsxd  rax, eax
    lea     rcx, [rel fact]
    mov     rcx, qword [rcx + rax*8]
    mov     rax, r8
    xor     edx, edx
    div     rcx
    mov     r8, rdx
    mov     r11, rax
    xor     ecx, ecx
    xor     eax, eax
.de4:
    cmp     ecx, esi
    jge     .de9
    movsxd  rdx, ecx
    movzx   edx, byte [rdi + rdx]
    cmp     dl, 255
    je      .de5
    cmp     rax, r11
    je      .de6
    inc     eax
.de5:
    inc     ecx
    jmp     .de4
.de6:
    mov     byte [rdi + rcx], 255
    movsxd  rax, r10d
    mov     byte [r9 + rax], dl
    inc     r10d
    jmp     .de3
.de9:
    ret

; void rev_prefix(const unsigned char *src, unsigned char *dst, int n, int len)
rev_prefix:
    xor     eax, eax
.rp1:
    cmp     eax, ecx
    jge     .rp2
    movsxd  r8, eax
    mov     r9d, ecx
    dec     r9d
    sub     r9d, eax
    movsxd  r9, r9d
    movzx   r10d, byte [rdi + r9]
    mov     byte [rsi + r8], r10b
    inc     eax
    jmp     .rp1
.rp2:
    cmp     eax, edx
    jge     .rp9
    movsxd  r8, eax
    movzx   r10d, byte [rdi + r8]
    mov     byte [rsi + r8], r10b
    inc     eax
    jmp     .rp2
.rp9:
    ret

; heap_push(d = r8, rank = r9)；r14 = 堆大小，r15 = hd 基址
heap_push:
    mov     rax, r14
    inc     r14
    mov     qword [r15 + rax*8], r8
    lea     rcx, [rel hr]
    mov     dword [rcx + rax*4], r9d
.hp1:
    test    rax, rax
    jz      .hp9
    lea     rcx, [rax - 1]
    shr     rcx, 1
    mov     rdx, qword [r15 + rcx*8]
    cmp     r8, rdx
    jl      .hp3
    jg      .hp9
    lea     r11, [rel hr]
    mov     edx, dword [r11 + rcx*4]
    cmp     r9d, edx
    jge     .hp9
.hp3:
    mov     rdx, qword [r15 + rcx*8]
    mov     r10, qword [r15 + rax*8]
    mov     qword [r15 + rcx*8], r10
    mov     qword [r15 + rax*8], rdx
    lea     r11, [rel hr]
    mov     edx, dword [r11 + rcx*4]
    mov     r10d, dword [r11 + rax*4]
    mov     dword [r11 + rcx*4], r10d
    mov     dword [r11 + rax*4], edx
    mov     rax, rcx
    jmp     .hp1
.hp9:
    ret

; heap_pop() -> rax = dist, rdx = rank
heap_pop:
    sub     rsp, 16
    mov     rax, qword [r15]
    lea     rcx, [rel hr]
    mov     edx, dword [rcx]
    mov     qword [rsp], rax
    mov     qword [rsp + 8], rdx
    dec     r14
    jz      .ho9
    mov     r8, qword [r15 + r14*8]
    mov     qword [r15], r8
    mov     r9d, dword [rcx + r14*4]
    mov     dword [rcx], r9d
    xor     ecx, ecx
.ho1:
    lea     r8, [rcx + rcx + 1]
    cmp     r8, r14
    jge     .ho9
    mov     r9, r8
    lea     r10, [r8 + 1]
    cmp     r10, r14
    jge     .ho2
    mov     r11, qword [r15 + r10*8]
    mov     rax, qword [r15 + r8*8]
    cmp     r11, rax
    jl      .ho3
    jg      .ho2
    lea     rdx, [rel hr]
    mov     r11d, dword [rdx + r10*4]
    mov     eax, dword [rdx + r8*4]
    cmp     r11d, eax
    jge     .ho2
.ho3:
    mov     r9, r10
.ho2:
    mov     r11, qword [r15 + r9*8]
    mov     rax, qword [r15 + rcx*8]
    cmp     r11, rax
    jl      .ho4
    jg      .ho9
    lea     rdx, [rel hr]
    mov     r11d, dword [rdx + r9*4]
    mov     eax, dword [rdx + rcx*4]
    cmp     r11d, eax
    jge     .ho9
.ho4:
    mov     r11, qword [r15 + r9*8]
    mov     rax, qword [r15 + rcx*8]
    mov     qword [r15 + rcx*8], r11
    mov     qword [r15 + r9*8], rax
    lea     rdx, [rel hr]
    mov     r11d, dword [rdx + r9*4]
    mov     eax, dword [rdx + rcx*4]
    mov     dword [rdx + rcx*4], r11d
    mov     dword [rdx + r9*4], eax
    mov     rcx, r9
    jmp     .ho1
.ho9:
    mov     rax, qword [rsp]
    mov     rdx, qword [rsp + 8]
    add     rsp, 16
    ret

global sortArray
sortArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     [rsp + 24], rdi
    mov     r12d, esi
    mov     rbx, rdx
    mov     r13d, ecx
    mov     rbp, r8

    lea     rax, [rel fact]
    mov     qword [rax], 1
    mov     ecx, 1
.fa1:
    cmp     ecx, r12d
    jg      .fa2
    mov     rdx, qword [rax + rcx*8 - 8]
    imul    rdx, rcx
    mov     qword [rax + rcx*8], rdx
    inc     ecx
    jmp     .fa1
.fa2:

    lea     rdi, [rel dist]
    mov     rax, INF
    mov     ecx, MAXST
    rep stosq

    mov     rdi, [rsp + 24]
    lea     rsi, [rel pb]
    xor     ecx, ecx
.cp1:
    cmp     ecx, r12d
    jge     .cp2
    movsxd  rax, ecx
    mov     edx, dword [rdi + rax*4]
    mov     byte [rsi + rax], dl
    inc     ecx
    jmp     .cp1
.cp2:

    lea     rdi, [rel pb]
    mov     esi, r12d
    call    enc_perm
    lea     rcx, [rel dist]
    mov     qword [rcx + rax*8], 0

    xor     r8d, r8d
    mov     r9, rax
    lea     r15, [rel hd]
    xor     r14d, r14d
    call    heap_push

.mn1:
    test    r14, r14
    jz      .mn7
    call    heap_pop
    mov     qword [rsp], rax
    mov     qword [rsp + 8], rdx
    lea     rcx, [rel dist]
    cmp     rax, qword [rcx + rdx*8]
    jg      .mn1
    test    rdx, rdx
    jz      .mn6

    mov     edi, edx
    mov     esi, r12d
    lea     rdx, [rel pb]
    call    dec_perm

    mov     dword [rsp + 16], 0
.op1:
    mov     eax, dword [rsp + 16]
    cmp     eax, r13d
    jge     .mn1
    movsxd  rcx, eax
    mov     ecx, dword [rbx + rcx*4]

    lea     rdi, [rel pb]
    lea     rsi, [rel qb]
    mov     edx, r12d
    call    rev_prefix

    lea     rdi, [rel qb]
    mov     esi, r12d
    call    enc_perm
    mov     r9, rax

    mov     eax, dword [rsp + 16]
    movsxd  rcx, eax
    movsxd  rcx, dword [rbp + rcx*4]
    mov     r8, qword [rsp]
    add     r8, rcx

    lea     rcx, [rel dist]
    cmp     r8, qword [rcx + r9*8]
    jge     .op2
    mov     qword [rcx + r9*8], r8
    call    heap_push
.op2:
    inc     dword [rsp + 16]
    jmp     .op1

.mn6:
    mov     eax, dword [rsp]
    jmp     .rt
.mn7:
    mov     eax, -1
.rt:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
