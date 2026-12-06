; LeetCode 1620. Coordinate with Maximum Network Quality
; int *bestCoordinate(int **towers, int towersSize, int *towersColSize,
;                     int *returnSize)
; 坐标范围只有 0..50，直接枚举每个整数坐标并计算信号质量。
; 质量 = sum(floor(qi / (1 + distance)))
; 为避免浮点误差，用整数判定 floor 值：m 满足 m*m*d <= (q-m)^2。
;
; System V AMD64 ABI: rdi = towers, esi = towersSize,
;                     rdx = towersColSize, rcx = returnSize

default rel

section .bss
align 4
best_coordinate_result:
    resd 2

section .text
global bestCoordinate
bestCoordinate:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; towers
    mov     r13d, esi               ; towersSize
    mov     r14, rcx                ; returnSize
    mov     dword [rsp], -1         ; maxQuality
    xor     r15d, r15d              ; bestX
    xor     ebx, ebx                ; bestY

    xor     r8d, r8d                ; x = 0
.xloop:
    cmp     r8d, 50
    jg      .xdone
    xor     r9d, r9d                ; y = 0

.yloop:
    cmp     r9d, 50
    jg      .ynext
    xor     r11d, r11d              ; quality
    xor     r10d, r10d              ; tower index

.tower:
    cmp     r10d, r13d
    jge     .tower_done

    mov     rax, [r12 + r10*8]
    mov     ecx, r8d
    sub     ecx, dword [rax]
    imul    ecx, ecx                ; dx^2
    mov     edx, r9d
    sub     edx, dword [rax + 4]
    imul    edx, edx                ; dy^2
    add     ecx, edx                ; d

    mov     edx, dword [rax + 8]    ; q

    ; 求最大的 m <= q 满足 m*(1+sqrt(d)) <= q
    mov     eax, edx
.mcheck:
    test    eax, eax
    je      .mfound
    mov     esi, edx
    sub     esi, eax                ; t = q - m
    mov     edi, eax
    imul    edi, eax
    imul    edi, ecx                ; m^2 * d
    imul    esi, esi                ; t^2
    cmp     edi, esi
    jle     .mfound
    dec     eax
    jmp     .mcheck

.mfound:
    add     r11d, eax

.next_tower:
    inc     r10d
    jmp     .tower

.tower_done:
    cmp     r11d, dword [rsp]
    jle     .no_update              ; 严格大于才能保留较小坐标
    mov     dword [rsp], r11d
    mov     r15d, r8d
    mov     ebx, r9d

.no_update:
    inc     r9d
    jmp     .yloop

.ynext:
    inc     r8d
    jmp     .xloop

.xdone:
    mov     dword [r14], 2
    lea     rax, [rel best_coordinate_result]
    mov     dword [rax], r15d
    mov     dword [rax + 4], ebx

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
