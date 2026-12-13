; LeetCode 447. Number of Boomerangs
; int numberOfBoomerangs(int **points, int pointsSize, int *pointsColSize)
;
; 对每个点 i，把其余点到 i 的距离平方收集起来排序，同一距离有 m 个点时可组成 m*(m-1) 个回旋镖。

default rel

section .bss
align 4
d447: resq 505

section .text

global numberOfBoomerangs
numberOfBoomerangs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel d447]

    xor     r15d, r15d        ; 答案
    xor     ebx, ebx          ; i
.outer:
    cmp     ebx, r13d
    jge     .done
    movsxd  rax, ebx
    mov     r8, [r12 + rax*8]
    movsxd  rbp, dword [r8]
    movsxd  r9, dword [r8 + 4]
    xor     ecx, ecx          ; 计数
    xor     edx, edx          ; j
.inner:
    cmp     edx, r13d
    jge     .inner_done
    cmp     edx, ebx
    je      .in_next
    movsxd  rax, edx
    mov     r10, [r12 + rax*8]
    movsxd  r11, dword [r10]
    sub     r11, rbp
    imul    r11, r11
    movsxd  r10, dword [r10 + 4]
    sub     r10, r9
    imul    r10, r10
    add     r11, r10
    movsxd  rax, ecx
    mov     [r14 + rax*8], r11
    inc     ecx
.in_next:
    inc     edx
    jmp     .inner
.inner_done:
    mov     edx, 1
.sort_i:
    cmp     edx, ecx
    jge     .sort_done
    movsxd  rax, edx
    mov     r8, [r14 + rax*8]
    mov     r9d, edx
    dec     r9d
.sort_j:
    cmp     r9d, 0
    jl      .sort_place
    movsxd  rax, r9d
    mov     r10, [r14 + rax*8]
    cmp     r10, r8
    jle     .sort_place
    mov     [r14 + rax*8 + 8], r10
    dec     r9d
    jmp     .sort_j
.sort_place:
    movsxd  rax, r9d
    mov     [r14 + rax*8 + 8], r8
    inc     edx
    jmp     .sort_i
.sort_done:
    xor     edx, edx
.run:
    cmp     edx, ecx
    jge     .run_done
    movsxd  rax, edx
    mov     r8, [r14 + rax*8]
    mov     r9d, edx
.count:
    cmp     r9d, ecx
    jge     .count_done
    movsxd  rax, r9d
    cmp     [r14 + rax*8], r8
    jne     .count_done
    inc     r9d
    jmp     .count
.count_done:
    mov     eax, r9d
    sub     eax, edx
    imul    eax, eax
    sub     eax, r9d
    add     eax, edx
    add     r15d, eax
    mov     edx, r9d
    jmp     .run
.run_done:
    inc     ebx
    jmp     .outer
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret