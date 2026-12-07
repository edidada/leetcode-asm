; LeetCode 2661. First Completely Painted Row or Column
; int firstCompleteIndex(int *arr, int arrSize, int **mat, int matSize,
;                        int *matColSize)
; 值 -> (行, 列) 映射；按 arr 顺序给行列计数，某行/列计数满即返回当前下标。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = mat,
;                     ecx = matSize, r8 = matColSize

default rel

section .bss
align 4
fi_pos: resd 100002
fi_row: resd 100005
fi_col: resd 100005

section .text
global firstCompleteIndex
firstCompleteIndex:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r15, rdi                ; arr
    mov     ebp, esi                ; arrSize
    mov     r12, rdx                ; mat
    mov     r13d, ecx               ; rows
    mov     r14d, dword [r8]        ; cols

    lea     rbx, [rel fi_pos]

    ; pos[value] = r * cols + c
    xor     r8d, r8d                ; r
.build_rows:
    cmp     r8d, r13d
    jge     .zero_counts
    mov     r9, qword [r12 + r8*8]  ; 第 r 行
    xor     ecx, ecx                ; c
.build_cols:
    cmp     ecx, r14d
    jge     .next_row
    mov     eax, dword [r9 + rcx*4] ; value
    mov     edx, r8d
    imul    edx, r14d
    add     edx, ecx
    mov     dword [rbx + rax*4], edx
    inc     ecx
    jmp     .build_cols
.next_row:
    inc     r8d
    jmp     .build_rows

.zero_counts:
    lea     r8, [rel fi_row]
    lea     r9, [rel fi_col]
    xor     eax, eax
.zrow:
    cmp     eax, r13d
    jge     .zcol_setup
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zrow
.zcol_setup:
    xor     eax, eax
.zcol:
    cmp     eax, r14d
    jge     .scan_setup
    mov     dword [r9 + rax*4], 0
    inc     eax
    jmp     .zcol

.scan_setup:
    xor     r10d, r10d              ; arr 下标
.scan:
    cmp     r10d, ebp
    jge     .not_found
    mov     eax, dword [r15 + r10*4] ; value
    mov     eax, dword [rbx + rax*4] ; p = r*cols+c
    xor     edx, edx
    div     r14d                     ; eax = r, edx = c
    mov     ecx, eax                 ; r
    mov     r11d, edx                ; c

    mov     edi, dword [r8 + rcx*4]
    inc     edi
    mov     dword [r8 + rcx*4], edi
    cmp     edi, r14d
    je      .found

    mov     edi, dword [r9 + r11*4]
    inc     edi
    mov     dword [r9 + r11*4], edi
    cmp     edi, r13d
    je      .found

    inc     r10d
    jmp     .scan

.found:
    mov     eax, r10d
    jmp     .ret
.not_found:
    mov     eax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
