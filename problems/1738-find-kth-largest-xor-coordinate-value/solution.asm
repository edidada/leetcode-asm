; LeetCode 1738. Find Kth Largest XOR Coordinate Value
; int kthLargestValue(int** matrix, int matrixSize, int* matrixColSize, int k)
;
; 二维前缀异或后，用计数排序从大到小找第 k 个。

section .bss
pre38:  resd 100005
cnt38:  resd 1100000

section .text
global kthLargestValue
kthLargestValue:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; matrix
    mov     r12d, esi                ; rows
    mov     eax, [rdx]               ; cols
    mov     r13d, eax
    mov     r14d, ecx                ; k

    ; 二维前缀异或，pre38[(i+1)*(cols+1) + (j+1)]
    mov     eax, r13d
    inc     eax
    mov     r15d, eax                ; 行跨度 = cols+1
    lea     r8, [rel pre38]
    ; 清零
    mov     eax, r12d
    inc     eax
    imul    eax, r15d
    xor     ecx, ecx
.z:
    cmp     ecx, eax
    jge     .zd
    movsxd  rdx, ecx
    mov     dword [r8 + rdx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     ecx, ecx                 ; i
.rows:
    cmp     ecx, r12d
    jge     .rowsd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]       ; 行指针
    xor     r9d, r9d                 ; j
.cols:
    cmp     r9d, r13d
    jge     .colsd
    ; pre = 左 ^ 上 ^ 左上 ^ 当前
    mov     eax, ecx
    inc     eax
    imul    eax, r15d
    add     eax, r9d
    inc     eax                      ; 当前格子位置 (i+1)*(c+1)+(j+1)
    mov     r10d, eax                ; 保存位置
    ; 左
    movsxd  rax, eax
    dec     rax
    mov     r11d, [r8 + rax*4]
    ; 上
    mov     eax, r10d
    sub     eax, r15d
    cdqe
    xor     r11d, [r8 + rax*4]
    ; 左上
    mov     eax, r10d
    sub     eax, r15d
    dec     eax
    cdqe
    xor     r11d, [r8 + rax*4]
    ; 当前值
    movsxd  rax, r9d
    xor     r11d, [rdx + rax*4]
    movsxd  rax, r10d
    mov     [r8 + rax*4], r11d
    inc     r9d
    jmp     .cols
.colsd:
    inc     ecx
    jmp     .rows
.rowsd:
    ; 计数排序
    lea     r9, [rel cnt38]
    mov     ecx, 1048576
    xor     eax, eax
.cz:
    dec     ecx
    js      .czd
    movsxd  rdx, ecx
    mov     dword [r9 + rdx*4], 0
    jmp     .cz
.czd:
    xor     ecx, ecx                 ; i
.collect:
    cmp     ecx, r12d
    jge     .cold
    xor     r10d, r10d               ; j
.cin:
    cmp     r10d, r13d
    jge     .cind
    mov     eax, ecx
    inc     eax
    imul    eax, r15d
    add     eax, r10d
    inc     eax                      ; (i+1)*(cols+1)+(j+1)
    cdqe
    mov     eax, [r8 + rax*4]
    cdqe
    inc     dword [r9 + rax*4]
    inc     r10d
    jmp     .cin
.cind:
    inc     ecx
    jmp     .collect
.cold:
    ; 从大到小找第 k 个
    mov     ecx, 1048575
    mov     r11d, r14d
.seek:
    test    ecx, ecx
    js      .done
    movsxd  rax, ecx
    mov     eax, [r9 + rax*4]
    cmp     eax, r11d
    jge     .done
    sub     r11d, eax
    dec     ecx
    jmp     .seek
.done:
    mov     eax, ecx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
