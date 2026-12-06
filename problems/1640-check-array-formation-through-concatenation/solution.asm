; LeetCode 1640. Check Array Formation Through Concatenation
; bool canFormArray(int *arr, int arrSize, int **pieces, int piecesSize,
;                   int *piecesColSize)
; 依次处理 arr：找到首元素等于 arr[i] 的 piece，验证后续元素连续匹配后跳过整段。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = pieces,
;                     ecx = piecesSize, r8 = piecesColSize

default rel

section .text
global canFormArray
canFormArray:
    push    rbx
    push    r12
    push    r13
    xor     r9d, r9d                ; i
.outer:
    cmp     r9d, esi
    jge     .true
    mov     r12d, dword [rdi + r9*4]
    xor     r10d, r10d              ; piece 下标
.search:
    cmp     r10d, ecx
    jge     .false
    mov     rax, qword [rdx + r10*8]
    cmp     dword [rax], r12d
    je      .found_piece
    inc     r10d
    jmp     .search

.found_piece:
    mov     r11, rax
    mov     eax, dword [r8 + r10*4] ; piece 长度
    xor     ebx, ebx                ; k
.verify:
    cmp     ebx, eax
    jge     .advance
    mov     r13d, r9d
    add     r13d, ebx
    cmp     r13d, esi
    jge     .false
    mov     r13d, dword [rdi + r13*4]
    cmp     r13d, dword [r11 + rbx*4]
    jne     .false
    inc     ebx
    jmp     .verify
.advance:
    add     r9d, eax
    jmp     .outer

.true:
    mov     eax, 1
    jmp     .ret
.false:
    xor     eax, eax
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
