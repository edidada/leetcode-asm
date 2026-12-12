; LeetCode 1240. Tiling a Rectangle with the Fewest Squares
; int tilingRectangle(int n, int m)
;
; 以「每列已填高度」为状态做 DFS：每次找到最矮的列，尝试放 1..k 的方块，
; 记录全局最优并剪枝。

section .bss
align 16
hg:     resd 16
best40: resd 1
gn:     resd 1
gm:     resd 1

section .text
global tilingRectangle
tilingRectangle:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     eax, edi
    mov     ecx, esi
    cmp     eax, ecx
    jge     .set
    xchg    eax, ecx
.set:
    mov     [rel gn], eax             ; 高度上限（较大的边）
    mov     [rel gm], ecx             ; 宽度（较小的边）

    lea     rdi, [rel hg]
    mov     ecx, [rel gm]
    xor     eax, eax
    rep stosd
    mov     dword [rel best40], 100

    xor     edi, edi
    call    fill
    mov     eax, [rel best40]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void fill(int cur)
fill:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, edi                 ; cur
    mov     eax, [rel best40]
    cmp     r12d, eax
    jge     .r

    lea     rbx, [rel hg]
    mov     r10d, [rel gm]

    xor     r13d, r13d                ; i
    mov     r14d, 1000                ; min height
    xor     r15d, r15d                ; min index
    xor     r8d, r8d
.ml:
    cmp     r8d, r10d
    jge     .mld
    mov     eax, [rbx + r8*4]
    cmp     eax, r14d
    jge     .mln
    mov     r14d, eax
    mov     r15d, r8d
.mln:
    inc     r8d
    jmp     .ml
.mld:
    cmp     r14d, [rel gn]
    jge     .upd
    mov     dword [rsp], 1            ; s = 1
.sl:
    mov     eax, [rsp]
    lea     edx, [r15d + eax]
    cmp     edx, r10d
    jg      .sd
    mov     edx, eax
    add     edx, r14d
    cmp     edx, [rel gn]
    jg      .sd
    xor     r11d, r11d
.ck:
    mov     eax, [rsp]
    cmp     r11d, eax
    jge     .place
    lea     eax, [r15d + r11d]
    movsxd  rax, eax
    cmp     dword [rbx + rax*4], r14d
    jne     .sd
    inc     r11d
    jmp     .ck
.place:
    xor     r11d, r11d
.st:
    mov     eax, [rsp]
    cmp     r11d, eax
    jge     .rec
    lea     eax, [r15d + r11d]
    movsxd  rax, eax
    mov     edx, [rsp]
    add     edx, r14d
    mov     [rbx + rax*4], edx
    inc     r11d
    jmp     .st
.rec:
    lea     edi, [r12d + 1]
    call    fill
    xor     r11d, r11d
.rs:
    mov     eax, [rsp]
    cmp     r11d, eax
    jge     .rsd
    lea     eax, [r15d + r11d]
    movsxd  rax, eax
    mov     [rbx + rax*4], r14d
    inc     r11d
    jmp     .rs
.rsd:
    inc     dword [rsp]
    jmp     .sl
.sd:
    jmp     .r
.upd:
    mov     eax, r12d
    cmp     eax, [rel best40]
    jge     .r
    mov     [rel best40], eax
.r:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits