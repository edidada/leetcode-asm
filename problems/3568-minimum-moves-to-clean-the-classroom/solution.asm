; LeetCode 3568. Minimum Moves to Clean the Classroom
; int minMoves(char **classroom, int classroomSize, int *classroomColSize,
;              int energy)
; BFS 状态 = (位置, 已收集垃圾的位掩码, 剩余能量)。
; 'X' 不能通过，'L' 捡起垃圾，'R' 把能量恢复到满值。
; 每走一步能量减 1，BFS 第一次到达“掩码全 1”的状态即为最少步数。
;
; System V AMD64 ABI: rdi = classroom, esi = rows, rdx = classroomColSize,
;                     ecx = energy

default rel

%define MAX_STATES 20889600

section .bss
moves_grid:
    resb 400
moves_lit:
    resd 400
moves_vis:
    resb MAX_STATES
moves_q:
    resd MAX_STATES

section .text

; 尝试从当前位置走到 edi 指向的格子。
; 输入：edi = 新位置，r8d = 当前掩码，r11d = 当前能量
; 使用：r12 = 格子数组，rbp = visited，rbx = 队列，r13d = 格子数，
;       r14d = 能量档位数，r15d = 满掩码
%macro TRYNP 0
    movzx   eax, byte [r12 + rdi]
    cmp     al, 'X'
    je      %%skip

    mov     esi, r11d
    dec     esi
    cmp     al, 'R'
    jne     %%not_r
    mov     esi, dword [rsp + 24]   ; 充电格恢复满能量
%%not_r:
    mov     ecx, r8d
    cmp     al, 'L'
    jne     %%not_l
    mov     r10, qword [rsp + 32]
    or      ecx, dword [r10 + rdi*4]
%%not_l:
    mov     eax, ecx
    imul    eax, r13d
    add     eax, edi
    imul    eax, r14d
    add     eax, esi
    cmp     byte [rbp + rax], 0
    jne     %%skip
    mov     byte [rbp + rax], 1
    mov     edx, dword [rsp + 4]
    mov     dword [rbx + rdx*4], eax
    inc     edx
    mov     dword [rsp + 4], edx
    inc     dword [rsp + 16]
%%skip:
%endmacro

global minMoves
minMoves:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64

    mov     dword [rsp + 24], ecx    ; 满能量
    mov     eax, dword [rdx]
    mov     dword [rsp + 20], eax    ; 列数
    mov     dword [rsp + 40], esi    ; 行数
    mov     r12, rdi                 ; classroom
    mov     r13d, esi                ; rows

    lea     rbx, [rel moves_lit]
    lea     rbp, [rel moves_grid]

    xor     eax, eax
.clr_lit:
    mov     dword [rbx + rax*4], 0
    inc     eax
    cmp     eax, 400
    jl      .clr_lit

    xor     r8d, r8d                 ; row
    xor     r9d, r9d                 ; 垃圾数量
    xor     r10d, r10d               ; 起点位置
.row:
    cmp     r8d, r13d
    jge     .parsed
    mov     rax, qword [r12 + r8*8]
    xor     r11d, r11d               ; col
.col:
    cmp     r11d, dword [rsp + 20]
    jge     .next_row
    mov     dl, byte [rax + r11]
    mov     esi, r8d
    imul    esi, dword [rsp + 20]
    add     esi, r11d
    mov     byte [rbp + rsi], dl

    cmp     dl, 'S'
    jne     .not_start
    mov     r10d, esi
.not_start:
    cmp     dl, 'L'
    jne     .not_litter
    mov     ecx, r9d
    mov     edi, 1
    shl     edi, cl
    mov     dword [rbx + rsi*4], edi
    inc     r9d
.not_litter:
    inc     r11d
    jmp     .col
.next_row:
    inc     r8d
    jmp     .row

.parsed:
    test    r9d, r9d
    jz      .ret_zero

    mov     r15d, 1
    mov     ecx, r9d
    shl     r15d, cl                 ; 满掩码
    dec     r15d

    mov     r13d, dword [rsp + 40]
    imul    r13d, dword [rsp + 20]   ; 格子总数
    mov     r14d, dword [rsp + 24]
    inc     r14d                     ; 能量档位数

    mov     eax, r15d
    inc     eax
    imul    eax, r13d
    imul    eax, r14d
    mov     qword [rsp + 48], rax    ; 状态总数

    lea     r12, [rel moves_grid]
    lea     rax, [rel moves_lit]
    mov     qword [rsp + 32], rax

    lea     rbp, [rel moves_vis]
    mov     rcx, qword [rsp + 48]
    xor     eax, eax
.clr_vis:
    cmp     rax, rcx
    jge     .vis_done
    mov     byte [rbp + rax], 0
    inc     rax
    jmp     .clr_vis
.vis_done:

    lea     rbx, [rel moves_q]
    mov     eax, r10d
    imul    eax, r14d
    add     eax, dword [rsp + 24]
    mov     byte [rbp + rax], 1
    mov     dword [rbx], eax

    mov     dword [rsp + 0], 0       ; head
    mov     dword [rsp + 4], 1       ; tail
    mov     dword [rsp + 8], 0       ; distance
    mov     dword [rsp + 12], 1      ; 当前层剩余
    mov     dword [rsp + 16], 0      ; 下一层数量

.level_loop:
    mov     eax, dword [rsp + 0]
    cmp     eax, dword [rsp + 4]
    jge     .fail

.state_loop:
    cmp     dword [rsp + 12], 0
    jle     .level_done

    mov     eax, dword [rsp + 0]
    mov     r10d, dword [rbx + rax*4]
    inc     eax
    mov     dword [rsp + 0], eax
    dec     dword [rsp + 12]

    mov     eax, r10d
    xor     edx, edx
    div     r14d
    mov     r11d, edx                ; 剩余能量
    xor     edx, edx
    div     r13d
    mov     r8d, eax                 ; 掩码
    mov     r9d, edx                 ; 位置

    cmp     r8d, r15d
    je      .success
    test    r11d, r11d
    jz      .state_loop

    mov     eax, r9d
    xor     edx, edx
    div     dword [rsp + 20]
    mov     dword [rsp + 28], eax    ; row
    mov     ecx, edx                 ; col

    test    ecx, ecx
    jz      .no_left
    mov     edi, r9d
    dec     edi
    TRYNP
.no_left:
    mov     edx, ecx
    inc     edx
    cmp     edx, dword [rsp + 20]
    jge     .no_right
    mov     edi, r9d
    inc     edi
    TRYNP
.no_right:
    cmp     dword [rsp + 28], 0
    jle     .no_up
    mov     edi, r9d
    sub     edi, dword [rsp + 20]
    TRYNP
.no_up:
    mov     eax, dword [rsp + 28]
    inc     eax
    cmp     eax, dword [rsp + 40]
    jge     .no_down
    mov     edi, r9d
    add     edi, dword [rsp + 20]
    TRYNP
.no_down:
    jmp     .state_loop

.level_done:
    mov     eax, dword [rsp + 16]
    test    eax, eax
    jz      .fail
    inc     dword [rsp + 8]
    mov     dword [rsp + 12], eax
    mov     dword [rsp + 16], 0
    jmp     .level_loop

.success:
    mov     eax, dword [rsp + 8]
    jmp     .done
.fail:
    mov     eax, -1
    jmp     .done
.ret_zero:
    xor     eax, eax
.done:
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
