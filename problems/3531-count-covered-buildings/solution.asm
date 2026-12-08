; LeetCode 3531. Count Covered Buildings
; int countCoveredBuildings(int n, int **buildings, int buildingsSize,
;                           int *buildingsColSize)
; 建筑 (r, c) 被覆盖当且仅当同一行左右都有建筑，且同一列上下都有建筑。
; 预处理每行的最小/最大列、每列的最小/最大行即可 O(1) 判断。
;
; System V AMD64 ABI:
;   rdi = n, esi = buildings, edx = buildingsSize, ecx = buildingsColSize

default rel

section .bss
align 4
cb_rowmin:
    resd 100005
cb_rowmax:
    resd 100005
cb_colmin:
    resd 100005
cb_colmax:
    resd 100005

section .text
global countCoveredBuildings
countCoveredBuildings:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13, rsi                ; buildings
    mov     r14d, edx               ; buildingsSize

    lea     rbx, [rel cb_rowmin]
    lea     rbp, [rel cb_rowmax]
    lea     r15, [rel cb_colmin]
    lea     r10, [rel cb_colmax]

    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .init_done
    mov     dword [rbx + rcx*4], 0x7fffffff
    mov     dword [rbp + rcx*4], -1
    mov     dword [r15 + rcx*4], 0x7fffffff
    mov     dword [r10 + rcx*4], -1
    inc     ecx
    jmp     .init
.init_done:

    xor     ecx, ecx
.scan:
    cmp     ecx, r14d
    jge     .count
    movsxd  rax, ecx
    mov     rsi, [r13 + rax*8]
    mov     edx, [rsi]              ; r
    mov     edi, [rsi + 4]          ; c
    movsxd  rdx, edx
    movsxd  rdi, edi

    mov     eax, [rbx + rdx*4]
    cmp     edi, eax
    jge     .rmin_ok
    mov     [rbx + rdx*4], edi
.rmin_ok:
    mov     eax, [rbp + rdx*4]
    cmp     edi, eax
    jle     .rmax_ok
    mov     [rbp + rdx*4], edi
.rmax_ok:
    mov     eax, [r15 + rdi*4]
    cmp     edx, eax
    jge     .cmin_ok
    mov     [r15 + rdi*4], edx
.cmin_ok:
    mov     eax, [r10 + rdi*4]
    cmp     edx, eax
    jle     .cmax_ok
    mov     [r10 + rdi*4], edx
.cmax_ok:
    inc     ecx
    jmp     .scan

.count:
    xor     r11d, r11d
    xor     ecx, ecx
.cl:
    cmp     ecx, r14d
    jge     .done
    movsxd  rax, ecx
    mov     rsi, [r13 + rax*8]
    mov     edx, [rsi]              ; r
    mov     edi, [rsi + 4]          ; c
    movsxd  rdx, edx
    movsxd  rdi, edi

    mov     eax, [rbx + rdx*4]
    cmp     eax, edi
    jge     .next
    mov     eax, [rbp + rdx*4]
    cmp     edi, eax
    jge     .next
    mov     eax, [r15 + rdi*4]
    cmp     eax, edx
    jge     .next
    mov     eax, [r10 + rdi*4]
    cmp     edx, eax
    jge     .next
    inc     r11d
.next:
    inc     ecx
    jmp     .cl
.done:
    mov     eax, r11d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
