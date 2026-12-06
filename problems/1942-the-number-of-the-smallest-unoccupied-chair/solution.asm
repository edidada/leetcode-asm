; LeetCode 1942. The Number of the Smallest Unoccupied Chair
; int smallestChair(int **times, int timesSize, int *timesColSize,
;                   int targetFriend)
; 按到达时间顺序安排朋友。chair_leave[c] 记录椅子 c 的占用者离开时间，
; 若 <= 当前到达时间则视为空闲。每次选择编号最小且空闲的椅子。
;
; System V AMD64 ABI:
;   rdi = times, esi = timesSize, rdx = timesColSize, ecx = targetFriend

default rel

section .bss
ord:         resd 20000
chair_leave: resd 20000

section .text
global smallestChair
smallestChair:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; times
    mov     r12d, esi               ; n
    mov     r13d, ecx               ; targetFriend

    lea     r14, [ord]
    lea     r15, [chair_leave]
    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .sort
    mov     dword [r14 + rcx*4], ecx
    mov     dword [r15 + rcx*4], 0
    inc     ecx
    jmp     .init

    ; 按到达时间对朋友下标做插入排序
.sort:
    mov     r8d, 1
.outer:
    cmp     r8d, r12d
    jge     .seat
    mov     r9d, dword [r14 + r8*4] ; key
    mov     r10, qword [rbx + r9*8]
    mov     r10d, dword [r10]       ; key 到达时间
    lea     r11, [r8 - 1]           ; j（64 位，便于处理 -1）
.shift:
    test    r11d, r11d
    js      .place
    mov     eax, dword [r14 + r11*4]
    mov     rdx, qword [rbx + rax*8]
    mov     edx, dword [rdx]
    cmp     edx, r10d
    jle     .place
    mov     eax, dword [r14 + r11*4]
    mov     dword [r14 + r11*4 + 4], eax
    dec     r11
    jmp     .shift
.place:
    mov     dword [r14 + r11*4 + 4], r9d
    inc     r8d
    jmp     .outer

.seat:
    xor     r8d, r8d                ; 已安排的朋友序号
.seat_loop:
    cmp     r8d, r12d
    jge     .not_found
    mov     r9d, dword [r14 + r8*4] ; 朋友下标
    mov     r10, qword [rbx + r9*8]
    mov     r11d, dword [r10]       ; 到达时间
    mov     r10d, dword [r10 + 4]   ; 离开时间

    xor     ecx, ecx
.chair_loop:
    mov     eax, dword [r15 + rcx*4]
    cmp     eax, r11d
    jle     .chair_found
    inc     ecx
    jmp     .chair_loop

.chair_found:
    cmp     r9d, r13d
    je      .found
    mov     dword [r15 + rcx*4], r10d
    inc     r8d
    jmp     .seat_loop

.found:
    mov     eax, ecx
    jmp     .done
.not_found:
    mov     eax, -1
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
