; LeetCode 916. Word Subsets
; char** wordSubsets(char** words1, int words1Size, char** words2, int words2Size, int* returnSize)
;
; 先把 words2 里每个字母的需求取“各单词出现的最大值”，再用这个总需求筛选 words1。

%define MAXW 10000

section .bss
align 4
req:  resd 32
cnt:  resd 32
outw: resq MAXW

section .text
global wordSubsets
wordSubsets:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi           ; words1
    mov     r12d, esi          ; words1Size
    mov     r13, rdx           ; words2
    mov     r14d, ecx          ; words2Size
    mov     [rsp + 8], r8      ; returnSize
    xor     ebp, ebp           ; 命中数

    ; req[] = 0
    lea     rdi, [rel req]
    xor     eax, eax
    xor     ecx, ecx
.zr:
    cmp     ecx, 26
    jge     .zrd
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .zr
.zrd:
    xor     r15d, r15d         ; words2 下标
.w2:
    cmp     r15d, r14d
    jge     .w2d
    lea     rdi, [rel cnt]
    xor     eax, eax
    xor     ecx, ecx
.zc:
    cmp     ecx, 26
    jge     .zcd
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .zc
.zcd:
    movsxd  rax, r15d
    mov     rsi, [r13 + rax*8]
    xor     ecx, ecx
.cw:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .cwd
    sub     eax, 'a'
    movsxd  rax, eax
    inc     dword [rdi + rax*4]
    inc     ecx
    jmp     .cw
.cwd:
    lea     rdi, [rel req]
    lea     rsi, [rel cnt]
    xor     ecx, ecx
.up:
    cmp     ecx, 26
    jge     .upd
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    cmp     edx, [rdi + rax*4]
    jle     .upn
    mov     [rdi + rax*4], edx
.upn:
    inc     ecx
    jmp     .up
.upd:
    inc     r15d
    jmp     .w2
.w2d:
    xor     r15d, r15d         ; words1 下标
.w1:
    cmp     r15d, r12d
    jge     .w1d
    lea     rdi, [rel cnt]
    xor     eax, eax
    xor     ecx, ecx
.zc2:
    cmp     ecx, 26
    jge     .zc2d
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .zc2
.zc2d:
    movsxd  rax, r15d
    mov     rsi, [rbx + rax*8]
    xor     ecx, ecx
.cw2:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .cw2d
    sub     eax, 'a'
    movsxd  rax, eax
    inc     dword [rdi + rax*4]
    inc     ecx
    jmp     .cw2
.cw2d:
    lea     rsi, [rel req]
    xor     ecx, ecx
.chk:
    cmp     ecx, 26
    jge     .hit
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    cmp     edx, [rsi + rax*4]
    jl      .next1
    inc     ecx
    jmp     .chk
.hit:
    lea     rdi, [rel outw]
    movsxd  rax, ebp
    movsxd  rdx, r15d
    mov     rcx, [rbx + rdx*8]
    mov     [rdi + rax*8], rcx
    inc     ebp
.next1:
    inc     r15d
    jmp     .w1
.w1d:
    mov     rax, [rsp + 8]
    mov     [rax], ebp
    lea     rax, [rel outw]
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits