; LeetCode 3143. Maximum Points Inside the Square
; int maxPointsInsideSquare(int **points, int pointsSize, int *pointsColSize, char *s)
; 把点按到原点的切比雪夫距离 d = max(|x|, |y|) 打包排序，
; 依次把距离相同的点作为一组。用 26 位掩码记录已出现的标签：
; 若某组内部标签重复，或与更小距离的标签冲突，则这一组及之后都不能包含，
; 之前的点数就是答案。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize,
;                      rcx = s

default rel

section .bss
align 8
pts_keys:
    resq 100005
pts_tmp:
    resq 100005

section .text
global maxPointsInsideSquare
maxPointsInsideSquare:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; points
    mov     r13d, esi               ; n
    mov     r14, rcx                ; s
    lea     rbx, [rel pts_keys]
    xor     r15d, r15d
.build:
    cmp     r15d, r13d
    jge     .sort
    mov     rax, qword [r12 + r15*8]
    movsxd  r8, dword [rax]
    movsxd  r9, dword [rax + 4]
    mov     r10, r8
    sar     r10, 63
    xor     r8, r10
    sub     r8, r10                 ; |x|
    mov     r10, r9
    sar     r10, 63
    xor     r9, r10
    sub     r9, r10                 ; |y|
    cmp     r8, r9
    jge     .have_d
    mov     r8, r9
.have_d:
    shl     r8, 5
    movzx   eax, byte [r14 + r15]
    sub     eax, 'a'
    or      r8, rax                 ; key = (d << 5) | tag
    mov     qword [rbx + r15*8], r8
    inc     r15d
    jmp     .build
.sort:
    mov     rdi, rbx
    mov     esi, r13d
    call    sort_qwords
    xor     ebx, ebx                ; 已处理点数
    xor     r15d, r15d              ; 已使用的标签掩码
    xor     r14d, r14d              ; 答案
.group:
    cmp     ebx, r13d
    jge     .done
    lea     r8, [rel pts_keys]
    mov     r9, qword [r8 + rbx*8]
    shr     r9, 5                   ; 当前组的距离
    xor     r10d, r10d              ; 组内标签掩码
    xor     r11d, r11d              ; 组内点数
    xor     r12d, r12d              ; 组内重复标记
.gloop:
    cmp     ebx, r13d
    jge     .gend
    mov     rax, qword [r8 + rbx*8]
    mov     rcx, rax
    shr     rcx, 5
    cmp     rcx, r9
    jne     .gend
    and     eax, 31                 ; tag
    bt      r10d, eax
    jc      .dup
    bts     r10d, eax
    jmp     .gnext
.dup:
    mov     r12d, 1
.gnext:
    inc     r11d
    inc     ebx
    jmp     .gloop
.gend:
    test    r12d, r12d
    jnz     .done
    test    r10d, r15d
    jnz     .done
    or      r15d, r10d
    add     r14d, r11d
    jmp     .group
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 自底向上归并排序，rdi = 数组，rsi = 元素个数。
sort_qwords:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    lea     r14, [rel pts_tmp]
    mov     r15d, 1                 ; width
.outer:
    cmp     r15, r13
    jge     .done
    xor     ebx, ebx                ; start
.pass:
    cmp     rbx, r13
    jge     .pass_done
    mov     r8, rbx
    add     r8, r15
    cmp     r8, r13
    jbe     .mid_ok
    mov     r8, r13                 ; mid = min(start+width, n)
.mid_ok:
    lea     r9, [rbx + r15*2]
    cmp     r9, r13
    jbe     .end_ok
    mov     r9, r13                 ; end = min(start+2*width, n)
.end_ok:
    mov     r10, rbx                ; 左指针
    mov     r11, r8                 ; 右指针
    mov     rcx, rbx                ; 输出指针
.merge:
    cmp     r10, r8
    jae     .take_right
    cmp     r11, r9
    jae     .take_left
    mov     rax, qword [r12 + r10*8]
    mov     rdx, qword [r12 + r11*8]
    cmp     rax, rdx
    jbe     .take_left
.take_right:
    cmp     r11, r9
    jae     .merge_done
    mov     rax, qword [r12 + r11*8]
    inc     r11
    mov     qword [r14 + rcx*8], rax
    inc     rcx
    jmp     .merge
.take_left:
    cmp     r10, r8
    jae     .merge_done
    mov     rax, qword [r12 + r10*8]
    inc     r10
    mov     qword [r14 + rcx*8], rax
    inc     rcx
    jmp     .merge
.merge_done:
    mov     rax, rbx
.copy:
    cmp     rax, r9
    jge     .copy_done
    mov     rdx, qword [r14 + rax*8]
    mov     qword [r12 + rax*8], rdx
    inc     rax
    jmp     .copy
.copy_done:
    mov     rbx, r9
    jmp     .pass
.pass_done:
    shl     r15, 1
    jmp     .outer
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
