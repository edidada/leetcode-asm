; LeetCode 2363. Merge Similar Items
; int **mergeSimilarItems(int **items1, int items1Size, int *items1ColSize,
;                         int **items2, int items2Size, int *items2ColSize,
;                         int *returnSize, int **returnColumnSizes)
; 值域很小（<= 1000），用按值索引的累加数组和存在标记，最后按值升序输出 [value, weightSum]。
;
; System V AMD64 ABI: rdi = items1, esi = n1, rdx = col1, rcx = items2, r8d = n2, r9 = col2,
;                     [rsp+8] = returnSize, [rsp+16] = returnColumnSizes

default rel

%define VMAX 1001

section .bss
align 16
mi_sum:  resd VMAX
mi_flag: resd VMAX
mi_rows: resd VMAX*2
mi_ptrs: resq VMAX
mi_cols: resd VMAX

section .text
global mergeSimilarItems
mergeSimilarItems:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; items1
    mov     r13d, esi               ; n1
    mov     r14, rcx                ; items2
    mov     r15d, r8d               ; n2
    mov     rbx, [rsp + 56]         ; returnSize
    mov     rbp, [rsp + 64]         ; returnColumnSizes

    lea     rdi, [rel mi_sum]
    lea     rsi, [rel mi_flag]
    xor     ecx, ecx
.clear:
    cmp     ecx, VMAX
    jge     .scan1
    mov     dword [rdi + rcx*4], 0
    mov     dword [rsi + rcx*4], 0
    inc     ecx
    jmp     .clear

.scan1:
    xor     ecx, ecx
.l1:
    cmp     ecx, r13d
    jge     .scan2
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    mov     r8d, [rdx]              ; value
    mov     r9d, [rdx + 4]          ; weight
    movsxd  rdx, r8d
    add     [rdi + rdx*4], r9d
    mov     dword [rsi + rdx*4], 1
    inc     ecx
    jmp     .l1

.scan2:
    xor     ecx, ecx
.l2:
    cmp     ecx, r15d
    jge     .build
    movsxd  rax, ecx
    mov     rdx, [r14 + rax*8]
    mov     r8d, [rdx]
    mov     r9d, [rdx + 4]
    movsxd  rdx, r8d
    add     [rdi + rdx*4], r9d
    mov     dword [rsi + rdx*4], 1
    inc     ecx
    jmp     .l2

.build:
    lea     r8, [rel mi_rows]
    lea     r9, [rel mi_ptrs]
    lea     r10, [rel mi_cols]
    xor     r11d, r11d              ; 输出个数
    mov     ecx, 1                  ; 值
.bloop:
    cmp     ecx, 1000
    jg      .done
    movsxd  rax, ecx
    cmp     dword [rsi + rax*4], 0
    je      .nextv
    movsxd  rax, r11d
    shl     rax, 3                  ; 每行 2 个 int
    lea     rdx, [r8 + rax]
    mov     [rdx], ecx
    mov     eax, [rdi + rcx*4]
    mov     [rdx + 4], eax
    movsxd  rax, r11d
    mov     [r9 + rax*8], rdx
    mov     dword [r10 + rax*4], 2
    inc     r11d
.nextv:
    inc     ecx
    jmp     .bloop
.done:
    mov     [rbx], r11d
    mov     [rbp], r10
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits