; LeetCode 4024. Nearest Available Drone
; int nearestDrone(int **drones, int dronesSize, int *dronesColSize, int *target, int targetSize)
; 依次检查每架无人机能否覆盖目标，取曼哈顿距离最小者，距离相同取下标最小。
;
; System V AMD64 ABI: rdi = drones, esi = n, rdx = colSize, rcx = target, r8d = targetSize

default rel

section .text
global nearestDrone
nearestDrone:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; drones
    mov     r13d, esi               ; n
    mov     r14d, [rcx]             ; tx
    mov     r15d, [rcx + 4]         ; ty
    mov     ebx, -1                 ; 答案下标
    mov     ebp, 0x7fffffff         ; 最优距离
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]      ; [x, y, range]
    mov     r8d, [rdx]
    sub     r8d, r14d
    mov     r9d, r8d
    neg     r9d
    cmp     r8d, 0
    jge     .ax
    mov     r8d, r9d
.ax:
    mov     r9d, [rdx + 4]
    sub     r9d, r15d
    mov     r10d, r9d
    neg     r10d
    cmp     r9d, 0
    jge     .ay
    mov     r9d, r10d
.ay:
    add     r8d, r9d                ; 曼哈顿距离
    cmp     r8d, [rdx + 8]          ; 射程
    jg      .next
    cmp     r8d, ebp
    jge     .next                   ; 同距离保留更小下标
    mov     ebp, r8d
    mov     ebx, ecx
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits