; LeetCode 1436. Destination City
; char *destCity(char ***paths, int pathsSize, int *pathsColSize)
; 终点城市就是只出现在每对的第二列、从未作为起点的城市。
;
; System V AMD64 ABI: rdi = paths, esi = pathsSize, rdx = pathsColSize

default rel

section .text
global destCity
destCity:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; paths
    mov     r13d, esi               ; size
    xor     ecx, ecx                ; 候选下标
.cand:
    cmp     ecx, r13d
    jge     .none
    movsxd  rax, ecx
    mov     r14, [r12 + rax*8]      ; paths[i]
    mov     r15, [r14 + 8]          ; 候选城市 = paths[i][1]
    xor     edx, edx                ; j
.scan:
    cmp     edx, r13d
    jge     .yes                    ; 所有起点都不等于它 → 终点
    movsxd  rax, edx
    mov     rbx, [r12 + rax*8]
    mov     rsi, [rbx]              ; paths[j][0]
    xor     r8d, r8d
.cmp:
    movzx   eax, byte [r15 + r8]
    movzx   r9d, byte [rsi + r8]
    cmp     eax, r9d
    jne     .nextj
    test    eax, eax
    jz      .nextcand               ; 完全相同 → 该候选是某条边的起点
    inc     r8d
    jmp     .cmp
.nextj:
    inc     edx
    jmp     .scan
.nextcand:
    inc     ecx
    jmp     .cand
.yes:
    mov     rax, r15
    jmp     .ret
.none:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits