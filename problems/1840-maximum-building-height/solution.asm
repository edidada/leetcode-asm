; LeetCode 1840. Maximum Building Height
; int maxBuilding(int n, int **restrictions, int restrictionsSize,
;                 int *restrictionsColSize)
; 加入 (1,0) 和 (n,n-1) 两个哨兵，按位置排序；先从左到右、再从右到左
; 用相邻位置高度差不超过 1 的约束收紧上界，最后在相邻限制之间求峰值。
;
; System V AMD64 ABI: edi = n, rsi = restrictions,
;                     edx = restrictionsSize, rcx = restrictionsColSize

default rel

section .bss
align 8
building_keys:
    resq 100002

section .text
global maxBuilding
maxBuilding:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r14d, edi               ; n
    mov     r12, rsi                ; restrictions
    mov     r13d, edx               ; restrictionsSize
    lea     r15, [rel building_keys]

    mov     rax, 0x100000000
    mov     [r15], rax              ; (1, 0)

    xor     ecx, ecx
.build:
    cmp     ecx, r13d
    jge     .sentinel
    mov     rax, [r12 + rcx*8]
    mov     edx, [rax]              ; id
    mov     esi, [rax + 4]          ; height
    mov     rax, rdx
    shl     rax, 32
    or      rax, rsi
    mov     [r15 + rcx*8 + 8], rax
    inc     ecx
    jmp     .build

.sentinel:
    mov     eax, r14d
    shl     rax, 32
    mov     edx, r14d
    dec     edx
    or      rax, rdx
    mov     ecx, r13d
    mov     [r15 + rcx*8 + 8], rax  ; (n, n-1)

    mov     ebp, r13d
    add     ebp, 2                  ; 总条数
    mov     rdi, r15
    mov     esi, ebp
    call    heap_sort_i64

    ; 去重：同一位置只保留高度最小的那条
    mov     r10, r15
    xor     r8d, r8d
    xor     r9d, r9d
.dedup:
    cmp     r8d, ebp
    jge     .dedup_done
    mov     rax, [r10 + r8*8]
    test    r9d, r9d
    jz      .keep
    mov     rdx, [r10 + r9*8 - 8]
    shr     rdx, 32
    mov     rcx, rax
    shr     rcx, 32
    cmp     rcx, rdx
    je      .skip
.keep:
    mov     [r10 + r9*8], rax
    inc     r9d
.skip:
    inc     r8d
    jmp     .dedup
.dedup_done:
    mov     ebp, r9d

    ; 从左到右收紧
    mov     r8d, 1
.left:
    cmp     r8d, ebp
    jge     .left_done
    mov     rax, [r10 + r8*8]
    mov     rdx, [r10 + r8*8 - 8]
    mov     rcx, rax
    shr     rcx, 32                 ; id_cur
    mov     r9, rdx
    shr     r9, 32                  ; id_prev
    sub     rcx, r9                 ; d
    mov     r9d, edx                ; h_prev
    add     r9, rcx                 ; 允许的最大高度
    mov     ecx, eax                ; h_cur
    cmp     rcx, r9
    jle     .left_next
    shr     rax, 32
    shl     rax, 32
    or      rax, r9
    mov     [r10 + r8*8], rax
.left_next:
    inc     r8d
    jmp     .left
.left_done:

    ; 从右到左收紧
    mov     r8d, ebp
    sub     r8d, 2
.right:
    test    r8d, r8d
    js      .right_done
    mov     rax, [r10 + r8*8]
    mov     rdx, [r10 + r8*8 + 8]
    mov     rcx, rdx
    shr     rcx, 32                 ; id_next
    mov     r9, rax
    shr     r9, 32                  ; id_cur
    sub     rcx, r9                 ; d
    mov     r9d, edx                ; h_next
    add     r9, rcx
    mov     ecx, eax                ; h_cur
    cmp     rcx, r9
    jle     .right_next
    shr     rax, 32
    shl     rax, 32
    or      rax, r9
    mov     [r10 + r8*8], rax
.right_next:
    dec     r8d
    jmp     .right
.right_done:

    ; 统计答案
    xor     r11d, r11d              ; best
    xor     r8d, r8d
.ans:
    cmp     r8d, ebp
    jge     .ans_done
    mov     rax, [r10 + r8*8]
    mov     ecx, eax
    cmp     ecx, r11d
    jle     .cand
    mov     r11d, ecx
.cand:
    mov     edx, r8d
    inc     edx
    cmp     edx, ebp
    jge     .ans_next
    mov     rdx, [r10 + r8*8 + 8]
    mov     rbx, rdx
    shr     rbx, 32                 ; id_next
    mov     rcx, rax
    shr     rcx, 32                 ; id_cur
    sub     rbx, rcx                ; d
    mov     ecx, eax                ; h_cur
    add     rcx, rbx
    mov     ebx, edx                ; h_next
    add     rcx, rbx
    shr     rcx, 1                  ; 两限制之间的峰值
    cmp     ecx, r11d
    jle     .ans_next
    mov     r11d, ecx
.ans_next:
    inc     r8d
    jmp     .ans
.ans_done:
    mov     eax, r11d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void heap_sort_i64(long *a, int n)
heap_sort_i64:
    cmp     esi, 2
    jl      .ret
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, esi
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    sift_down_i64
    dec     r13d
    jns     .build
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     rax, [rbx]
    mov     rcx, [rbx + r13*8]
    mov     [rbx], rcx
    mov     [rbx + r13*8], rax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift_down_i64
    dec     r13d
    jnz     .extract
    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; void sift_down_i64(long *a, int start, int end)
sift_down_i64:
    mov     eax, esi
    mov     r8, [rdi + rax*8]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10, [rdi + rcx*8]
    mov     r11, [rdi + r9*8]
    cmp     r11, r10
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9, [rdi + rcx*8]
    cmp     r8, r9
    jge     .place
    mov     [rdi + rax*8], r9
    mov     eax, ecx
    jmp     .loop
.place:
    mov     [rdi + rax*8], r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
