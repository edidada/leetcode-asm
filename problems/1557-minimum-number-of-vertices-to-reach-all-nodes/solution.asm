; LeetCode 1557. Minimum Number of Vertices to Reach All Nodes
; int *findSmallestSetOfVertices(int n, int **edges, int edgesSize,
;                                int *edgesColSize, int *returnSize)
; 在有向无环图中，入度为 0 的节点必须作为起点；从所有入度为 0 的节点出发
; 可以到达其余所有节点，因此答案就是入度为 0 的节点集合。
;
; System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, r8 = returnSize

default rel

section .bss
reach_indeg:
    resd 100000
reach_result:
    resd 100000

section .text
global findSmallestSetOfVertices
findSmallestSetOfVertices:
    lea     r9, [rel reach_indeg]
    xor     ecx, ecx
.zero:
    cmp     ecx, edi
    jge     .edges_init
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .zero

.edges_init:
    xor     ecx, ecx
.edge_loop:
    cmp     ecx, edx
    jge     .collect_init
    mov     rax, qword [rsi + rcx*8]
    mov     eax, dword [rax + 4]    ; 边的终点
    inc     dword [r9 + rax*4]
    inc     ecx
    jmp     .edge_loop

.collect_init:
    lea     r10, [rel reach_result]
    xor     ecx, ecx                ; 节点
    xor     r11d, r11d              ; 结果数量
.collect:
    cmp     ecx, edi
    jge     .done
    cmp     dword [r9 + rcx*4], 0
    jne     .collect_next
    mov     dword [r10 + r11*4], ecx
    inc     r11d
.collect_next:
    inc     ecx
    jmp     .collect

.done:
    mov     dword [r8], r11d
    mov     rax, r10
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
