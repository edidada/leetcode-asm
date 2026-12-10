; LeetCode 1319. Number of Operations to Make Network Connected
; int makeConnected(int n, int** connections, int connectionsSize, int* connectionsColSize)
;
; 并查集统计连通分量：边数少于 n-1 时不可能连通，返回 -1；
; 否则只需「分量数 - 1」条多余边即可把所有分量串起来。

section .bss
align 16
par19: resd 100000

section .text
global makeConnected
makeConnected:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    mov     rbx, rsi
    mov     r13d, edx

    mov     eax, r12d
    dec     eax
    cmp     r13d, eax
    jl      .no

    lea     r14, [rel par19]
    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .union
    mov     [r14 + rcx*4], ecx
    inc     ecx
    jmp     .init

.union:
    xor     r15d, r15d
.ul:
    cmp     r15d, r13d
    jge     .count
    mov     rax, [rbx + r15*8]
    mov     edi, [rax]
    call    find19
    mov     r8d, eax
    mov     rax, [rbx + r15*8]
    mov     edi, [rax+4]
    call    find19
    cmp     eax, r8d
    je      .un
    mov     [r14 + rax*4], r8d
.un:
    inc     r15d
    jmp     .ul

.count:
    xor     r8d, r8d
    xor     ecx, ecx
.cl:
    cmp     ecx, r12d
    jge     .done
    mov     edi, ecx
    call    find19
    cmp     eax, ecx
    jne     .cn
    inc     r8d
.cn:
    inc     ecx
    jmp     .cl
.done:
    mov     eax, r8d
    dec     eax
    jmp     .out
.no:
    mov     eax, -1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; int find19(int x)：只使用 rax/rdx/rdi，调用者可用 r8 暂存
find19:
    lea     rdx, [rel par19]
.f:
    mov     eax, [rdx + rdi*4]
    cmp     eax, edi
    je      .r
    mov     edi, eax
    jmp     .f
.r:
    mov     eax, edi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits