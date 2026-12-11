; LeetCode 1727. Largest Submatrix With Rearrangements
; int largestSubmatrix(int** matrix, int matrixSize, int* matrixColSize)
;
; 自底向上累计每列连续 1 的高度，逐行排序后取 h*(j+1)。

section .bss
hgt27: resd 100005
bkt27: resd 100005

section .text
global largestSubmatrix
largestSubmatrix:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; matrix
    mov     r12d, esi                ; rows
    mov     eax, [rdx]               ; cols
    mov     r13d, eax

    lea     r14, [rel hgt27]
    xor     ecx, ecx
.z:
    cmp     ecx, r13d
    jge     .zd
    movsxd  rax, ecx
    mov     dword [r14 + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r15d, r15d               ; 答案
    mov     ecx, r12d
    dec     ecx                      ; 从最后一行开始
.row:
    test    ecx, ecx
    js      .done
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]       ; 行指针
    xor     r8d, r8d                 ; j
.upd:
    cmp     r8d, r13d
    jge     .updd
    movsxd  rax, r8d
    mov     eax, [rdx + rax*4]
    test    eax, eax
    jz      .zero
    movsxd  rax, r8d
    inc     dword [r14 + rax*4]
    jmp     .upn
.zero:
    movsxd  rax, r8d
    mov     dword [r14 + rax*4], 0
.upn:
    inc     r8d
    jmp     .upd
.updd:
    ; 计数排序（高度 0..rows）
    lea     r9, [rel bkt27]
    mov     eax, r12d
    inc     eax
    xor     r8d, r8d
.cz2:
    cmp     r8d, eax
    jge     .cz2d
    movsxd  rdx, r8d
    mov     dword [r9 + rdx*4], 0
    inc     r8d
    jmp     .cz2
.cz2d:
    xor     r8d, r8d
.cnt2:
    cmp     r8d, r13d
    jge     .cnt2d
    movsxd  rax, r8d
    mov     eax, [r14 + rax*4]
    cdqe
    inc     dword [r9 + rax*4]
    inc     r8d
    jmp     .cnt2
.cnt2d:
    ; 从高到低遍历，累计列数
    mov     eax, r12d
    mov     r10d, eax                ; 当前高度
    xor     r11d, r11d               ; 已累计列数
.scan:
    test    r10d, r10d
    js      .scand
    movsxd  rax, r10d
    mov     eax, [r9 + rax*4]
    add     r11d, eax
    test    r11d, r11d
    jz      .next_h
    mov     eax, r10d
    imul    eax, r11d
    cmp     eax, r15d
    jle     .next_h
    mov     r15d, eax
.next_h:
    dec     r10d
    jmp     .scan
.scand:
    dec     ecx
    jmp     .row
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
