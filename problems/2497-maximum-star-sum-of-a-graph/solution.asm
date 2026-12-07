; LeetCode 2497. Maximum Star Sum of a Graph
; int maxStarSum(int *vals, int valsSize, int **edges, int edgesSize,
;                int *edgesColSize, int k)
; 建邻接表。对每个中心节点，用一个大小为 k 的小根堆维护邻接点中最大的
; 至多 k 个正值，堆内元素和加上自身值即为该中心的星和。取全局最大值。
;
; System V AMD64 ABI:
;   rdi = vals, esi = valsSize, rdx = edges, ecx = edgesSize,
;   r8 = edgesColSize, r9d = k

default rel

section .bss
align 4
mss_head:
    resd 100005
mss_to:
    resd 200010
mss_next:
    resd 200010
mss_heap:
    resd 100005

section .text
global maxStarSum
maxStarSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r13, rdi                ; vals
    mov     r14d, esi               ; n
    mov     r12d, r9d               ; k
    mov     rsi, rdx                ; edges
    mov     r9d, ecx                ; edgesSize

    lea     rbx, [rel mss_head]
    lea     rbp, [rel mss_to]
    lea     r15, [rel mss_next]

    mov     rdi, rbx
    mov     ecx, r14d
    mov     eax, -1
    rep     stosd

    xor     r8d, r8d
.build:
    cmp     r8d, r9d
    jge     .built
    mov     rax, qword [rsi + r8*8]
    mov     edi, dword [rax]
    mov     ecx, dword [rax + 4]
    lea     eax, [r8 + r8]
    mov     dword [rbp + rax*4], ecx
    mov     r11d, dword [rbx + rdi*4]
    mov     dword [r15 + rax*4], r11d
    mov     dword [rbx + rdi*4], eax
    inc     eax
    mov     dword [rbp + rax*4], edi
    mov     r11d, dword [rbx + rcx*4]
    mov     dword [r15 + rax*4], r11d
    mov     dword [rbx + rcx*4], eax
    inc     r8d
    jmp     .build

.built:
    lea     r10, [rel mss_heap]
    mov     eax, 0x80000000
    mov     dword [rsp], eax        ; best
    xor     r8d, r8d                ; center i

.node:
    cmp     r8d, r14d
    jge     .done
    xor     r9d, r9d                ; heap size
    mov     ecx, dword [rbx + r8*4]
.nbr:
    cmp     ecx, -1
    je      .nbr_done
    mov     edi, dword [rbp + rcx*4]
    mov     edx, dword [r13 + rdi*4]
    cmp     edx, 0
    jle     .nbr_next

    ; push edx into heap
    mov     eax, r9d
.push_up:
    test    eax, eax
    jz      .push_put
    lea     esi, [rax - 1]
    sar     esi, 1
    mov     r11d, dword [r10 + rsi*4]
    cmp     r11d, edx
    jle     .push_put
    mov     dword [r10 + rax*4], r11d
    mov     eax, esi
    jmp     .push_up
.push_put:
    mov     dword [r10 + rax*4], edx
    inc     r9d
    cmp     r9d, r12d
    jle     .nbr_next

    ; 堆大小超过 k，弹出最小值
    dec     r9d
    mov     edx, dword [r10 + r9*4]
    xor     eax, eax
.pop_down:
    lea     esi, [rax*2 + 1]
    cmp     esi, r9d
    jge     .pop_end
    lea     r11d, [rsi + 1]
    cmp     r11d, r9d
    jge     .pop_child
    mov     edi, dword [r10 + r11*4]
    cmp     edi, dword [r10 + rsi*4]
    jge     .pop_child
    mov     esi, r11d
.pop_child:
    mov     edi, dword [r10 + rsi*4]
    cmp     edi, edx
    jge     .pop_end
    mov     dword [r10 + rax*4], edi
    mov     eax, esi
    jmp     .pop_down
.pop_end:
    mov     dword [r10 + rax*4], edx
.nbr_next:
    mov     ecx, dword [r15 + rcx*4]
    jmp     .nbr

.nbr_done:
    xor     edx, edx
    xor     eax, eax
.sum:
    cmp     eax, r9d
    jge     .sum_done
    add     edx, dword [r10 + rax*4]
    inc     eax
    jmp     .sum
.sum_done:
    add     edx, dword [r13 + r8*4]
    cmp     edx, dword [rsp]
    jle     .next_node
    mov     dword [rsp], edx
.next_node:
    inc     r8d
    jmp     .node

.done:
    mov     eax, dword [rsp]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
