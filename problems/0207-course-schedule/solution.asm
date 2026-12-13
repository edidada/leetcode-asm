; LeetCode 207. Course Schedule
; bool canFinish(int numCourses, int **prerequisites, int prerequisitesSize, int *prerequisitesColSize)
;
; Kahn 拓扑排序：链式前向星存 b -> a 的边，入度为 0 的课入队。

default rel

section .bss
align 4
head207:  resd 2005
indeg207: resd 2005
to207:    resd 5005
nxt207:   resd 5005
q207:     resd 2005
m207:     resd 1

section .text

global canFinish
canFinish:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    mov     rbp, rsi
    mov     [m207], edx
    lea     r13, [rel head207]
    lea     r14, [rel indeg207]
    lea     r15, [rel to207]
    lea     rbx, [rel nxt207]

    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .init_done
    mov     dword [r13 + rcx*4], -1
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .init
.init_done:
    xor     r11d, r11d
.edges:
    cmp     r11d, [m207]
    jge     .edges_done
    mov     rax, [rbp + r11*8]
    mov     ecx, [rax]
    mov     edx, [rax + 4]
    mov     [r15 + r11*4], ecx
    mov     eax, [r13 + rdx*4]
    mov     [rbx + r11*4], eax
    mov     [r13 + rdx*4], r11d
    inc     dword [r14 + rcx*4]
    inc     r11d
    jmp     .edges
.edges_done:
    lea     r10, [rel q207]
    xor     ecx, ecx
    xor     edx, edx
.zero:
    cmp     ecx, r12d
    jge     .zero_done
    cmp     dword [r14 + rcx*4], 0
    jne     .z_next
    mov     [r10 + rdx*4], ecx
    inc     edx
.z_next:
    inc     ecx
    jmp     .zero
.zero_done:
    xor     ecx, ecx
    xor     r8d, r8d
.bfs:
    cmp     ecx, edx
    jge     .bfs_done
    mov     r9d, [r10 + rcx*4]
    inc     ecx
    inc     r8d
    mov     eax, [r13 + r9*4]
.nb:
    cmp     eax, -1
    je      .bfs
    mov     esi, [r15 + rax*4]
    dec     dword [r14 + rsi*4]
    jnz     .nb_next
    mov     [r10 + rdx*4], esi
    inc     edx
.nb_next:
    mov     eax, [rbx + rax*4]
    jmp     .nb
.bfs_done:
    xor     eax, eax
    cmp     r8d, r12d
    jne     .ret
    mov     eax, 1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret