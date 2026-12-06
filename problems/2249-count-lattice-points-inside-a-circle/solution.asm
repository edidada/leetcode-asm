; LeetCode 2249. Count Lattice Points Inside a Circle
; int countLatticePoints(int **circles, int circlesSize, int *circlesColSize)
; 暴力枚举每个圆覆盖的方框，用 dx^2 + dy^2 <= r^2 判断是否在圆内，
; 打在一张 301x301 的静态标记表上（坐标偏移 +100，允许负坐标）。
;
; System V AMD64 ABI: rdi = circles, esi = circlesSize, rdx = circlesColSize

default rel

%define GRID_W 301
%define OFFSET 100

section .bss
align 1
cl_grid: resb GRID_W * GRID_W

section .text
global countLatticePoints
countLatticePoints:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; circles
    mov     r13d, esi               ; circlesSize
    lea     r12, [rel cl_grid]

    lea     rdi, [rel cl_grid]
    mov     ecx, GRID_W * GRID_W
    xor     eax, eax
    rep stosb

    xor     r14d, r14d
.circle:
    cmp     r14d, r13d
    jge     .count_start

    mov     rax, qword [rbx + r14*8]
    mov     r8d, dword [rax]        ; cx
    mov     r9d, dword [rax + 4]    ; cy
    mov     r10d, dword [rax + 8]   ; r

    mov     r11d, r10d
    neg     r11d                    ; dx = -r
.dx:
    cmp     r11d, r10d
    jg      .dx_done
    mov     ecx, r10d
    neg     ecx                     ; dy = -r
.dy:
    cmp     ecx, r10d
    jg      .dy_done
    mov     eax, r11d
    imul    eax, r11d
    mov     edx, ecx
    imul    edx, ecx
    add     eax, edx
    mov     edx, r10d
    imul    edx, r10d
    cmp     eax, edx
    jg      .next_dy

    lea     eax, [r8 + r11 + OFFSET]
    imul    eax, GRID_W
    lea     edx, [r9 + rcx + OFFSET]
    add     eax, edx
    movsxd  rax, eax
    mov     byte [r12 + rax], 1
.next_dy:
    inc     ecx
    jmp     .dy
.dy_done:
    inc     r11d
    jmp     .dx
.dx_done:
    inc     r14d
    jmp     .circle

.count_start:
    xor     eax, eax
    xor     ecx, ecx
.count:
    cmp     ecx, GRID_W * GRID_W
    jge     .done
    cmp     byte [r12 + rcx], 0
    je      .count_next
    inc     eax
.count_next:
    inc     ecx
    jmp     .count
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
