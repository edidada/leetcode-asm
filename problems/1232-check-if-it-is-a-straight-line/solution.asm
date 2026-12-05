; LeetCode 1232. Check If It Is a Straight Line
; bool checkStraightLine(int **coordinates, int coordinatesSize,
;                        int *coordinatesColSize)
; 取前两个点确定方向向量 (dx, dy)，其余点必须满足叉积为 0：
; (x - x0) * dy == (y - y0) * dx。
;
; System V AMD64 ABI: rdi = coordinates, esi = coordinatesSize,
;                     rdx = coordinatesColSize, 返回值 eax (0/1)

default rel

section .text
global checkStraightLine
checkStraightLine:
    mov     r8, qword [rdi]         ; p0
    mov     r9, qword [rdi + 8]     ; p1

    mov     eax, dword [r8]         ; x0
    mov     ecx, dword [r8 + 4]     ; y0
    mov     edx, dword [r9]         ; x1
    mov     r10d, dword [r9 + 4]    ; y1

    mov     r11d, edx
    sub     r11d, eax               ; dx = x1 - x0
    mov     r8d, r10d
    sub     r8d, ecx                ; dy = y1 - y0

    movsxd  r11, r11d
    movsxd  r8, r8d
    movsxd  r9, eax                 ; x0
    movsxd  r10, ecx                ; y0

    mov     ecx, 2                  ; 从第 3 个点开始
.loop:
    cmp     ecx, esi
    jge     .true
    mov     rax, qword [rdi + rcx*8]
    movsxd  rdx, dword [rax]        ; x
    movsxd  rax, dword [rax + 4]    ; y
    sub     rdx, r9                 ; x - x0
    sub     rax, r10                ; y - y0
    imul    rdx, r8                 ; (x - x0) * dy
    imul    rax, r11                ; (y - y0) * dx
    cmp     rdx, rax
    jne     .false
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
