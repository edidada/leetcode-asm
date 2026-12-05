; LeetCode 1791. Find Center of Star Graph
; int findCenter(int **edges, int edgesSize, int *edgesColSize)
; 星形图的所有边都共享中心节点，因此前两条边的公共端点就是中心。
;
; System V AMD64 ABI: rdi = edges, esi = edgesSize, rdx = edgesColSize,
;                     返回值 eax

default rel

section .text
global findCenter
findCenter:
    mov     rax, qword [rdi]        ; 第一条边
    mov     r8d, dword [rax]        ; a
    mov     r9d, dword [rax + 4]    ; b

    mov     rax, qword [rdi + 8]    ; 第二条边
    mov     r10d, dword [rax]       ; c
    mov     r11d, dword [rax + 4]   ; d

    cmp     r8d, r10d
    je      .return_a
    cmp     r8d, r11d
    je      .return_a
    mov     eax, r9d
    ret

.return_a:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
