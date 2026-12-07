; LeetCode 2021. Brightest Position on Street
; int brightestPosition(int **lights, int lightsSize, int *lightsColSize)
; 每盏灯转化为两个差分事件，按坐标排序后扫描，记录最大亮度的最左位置。
;
; System V AMD64 ABI: rdi = lights, esi = lightsSize, rdx = lightsColSize

default rel

section .bss
align 8
brightness_events:
    resq 200002

section .text

; void ev_sift(long long *a, int start, int end)
ev_sift:
    mov     eax, esi
    mov     r8, qword [rdi + rax*8]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10, qword [rdi + rcx*8]
    mov     r11, qword [rdi + r9*8]
    cmp     r11, r10
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r10, qword [rdi + rcx*8]
    cmp     r8, r10
    jge     .place
    mov     qword [rdi + rax*8], r10
    mov     eax, ecx
    jmp     .loop
.place:
    mov     qword [rdi + rax*8], r8
    ret

; void ev_sort(long long *a, int n)
ev_sort:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 2
    jl      .done
    mov     r13d, r12d
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    ev_sift
    dec     r13d
    jns     .build
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     rax, qword [rbx]
    mov     rcx, qword [rbx + r13*8]
    mov     qword [rbx], rcx
    mov     qword [rbx + r13*8], rax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    ev_sift
    dec     r13d
    jnz     .extract
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global brightestPosition
brightestPosition:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; lights
    mov     r12d, esi               ; n
    lea     r13, [rel brightness_events]

    xor     ecx, ecx
.build:
    cmp     ecx, r12d
    jge     .sort
    mov     rax, qword [rbx + rcx*8]
    movsxd  r8, dword [rax]         ; position
    mov     r9d, dword [rax + 4]    ; range
    lea     edx, [rcx*2]

    ; 起点事件： (position - range, +1)
    movsxd  r10, r9d
    mov     r11, r8
    sub     r11, r10
    shl     r11, 32
    or      r11, 1
    mov     qword [r13 + rdx*8], r11

    ; 终点事件： (position + range + 1, -1)
    movsxd  r11, r9d
    add     r11, r8
    inc     r11
    shl     r11, 32
    mov     r10d, 0xffffffff
    or      r11, r10
    mov     qword [r13 + rdx*8 + 8], r11
    inc     ecx
    jmp     .build

.sort:
    lea     rdi, [rel brightness_events]
    lea     esi, [r12 + r12]
    call    ev_sort

    xor     ecx, ecx                ; event index
    xor     r8d, r8d                ; current brightness
    mov     r9d, -1                 ; best brightness
    xor     r10d, r10d              ; best position
    lea     r11d, [r12 + r12]       ; total events

.sweep:
    cmp     ecx, r11d
    jge     .done
    mov     rax, qword [r13 + rcx*8]
    mov     rdx, rax
    sar     rdx, 32                 ; position
.group:
    cmp     ecx, r11d
    jge     .group_done
    mov     rax, qword [r13 + rcx*8]
    mov     rsi, rax
    sar     rsi, 32
    cmp     rsi, rdx
    jne     .group_done
    movsxd  rsi, eax                ; delta (+1 / -1)
    add     r8d, esi
    inc     ecx
    jmp     .group
.group_done:
    cmp     r8d, r9d
    jle     .sweep
    mov     r9d, r8d
    mov     r10d, edx
    jmp     .sweep

.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
