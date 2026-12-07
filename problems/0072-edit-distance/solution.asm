; LeetCode 72. Edit Distance
; int editDistance(char *word1, char *word2)
; 二维 DP（静态 256x256 表，行跨度 1024 字节）。
;
; System V AMD64 ABI: rdi = word1, rsi = word2

default rel

section .bss
align 16
ed_dp:
    resd 65536

section .text
global editDistance
editDistance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    xor     r14d, r14d
.l1:
    cmp     byte [r12 + r14], 0
    je      .l1_done
    inc     r14d
    jmp     .l1
.l1_done:
    xor     r15d, r15d
.l2:
    cmp     byte [r13 + r15], 0
    je      .l2_done
    inc     r15d
    jmp     .l2
.l2_done:
    lea     r8, [rel ed_dp]
    xor     ecx, ecx
.row0:
    cmp     ecx, r15d
    jg      .rows
    mov     dword [r8 + rcx * 4], ecx
    inc     ecx
    jmp     .row0
.rows:
    lea     rbx, [r8 + 1024]
    mov     ecx, 1
.i:
    cmp     ecx, r14d
    jg      .done
    mov     dword [rbx], ecx
    mov     r10d, 1
.j:
    cmp     r10d, r15d
    jg      .next_row
    mov     eax, ecx
    dec     eax
    movzx   edx, byte [r12 + rax]
    mov     eax, r10d
    dec     eax
    movzx   edi, byte [r13 + rax]
    mov     r9d, dword [rbx + r10 * 4 - 1028]
    cmp     edx, edi
    je      .cost_ok
    inc     r9d
.cost_ok:
    mov     eax, dword [rbx + r10 * 4 - 1024]
    inc     eax
    cmp     eax, r9d
    jge     .third
    mov     r9d, eax
.third:
    mov     eax, dword [rbx + r10 * 4 - 4]
    inc     eax
    cmp     eax, r9d
    jge     .store
    mov     r9d, eax
.store:
    mov     dword [rbx + r10 * 4], r9d
    inc     r10d
    jmp     .j
.next_row:
    add     rbx, 1024
    inc     ecx
    jmp     .i
.done:
    movsxd  rax, r14d
    shl     rax, 10
    movsxd  rdx, r15d
    shl     rdx, 2
    add     rax, rdx
    mov     eax, dword [r8 + rax]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
