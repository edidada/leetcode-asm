; LeetCode 3623. Count Number of Trapezoids I
; int countTrapezoids(int **points, int pointsSize, int *pointsColSize)
; 水平梯形要求有一对平行于 x 轴的边，因此两个底边必须分别位于不同的 y。
; 按 y 分组，若某个 y 上有 v 个点，则能形成 C(v,2) 条水平边。
; 扫描每个 y 组，把当前组的边数 t 与之前所有组边数之和 s 相乘累加。
; 答案对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize

default rel

section .bss
align 8
ys:     resd 100005

section .text
; 升序排序整数数组：rdi = a, esi = n
sift_int:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .done
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .cmp
    mov     ecx, [rdi + rax*4]
    mov     r11d, [rdi + rdx*4]
    cmp     ecx, r11d
    jge     .cmp
    mov     eax, edx
.cmp:
    mov     ecx, [rdi + rax*4]
    mov     edx, [rdi + r9*4]
    cmp     edx, ecx
    jge     .done
    mov     [rdi + r9*4], ecx
    mov     [rdi + rax*4], edx
    mov     r9d, eax
    jmp     sift_int
.done:
    ret

sort_ints:
    push    rbx
    mov     r8d, esi
    shr     r8d, 1
    dec     r8d
.build:
    test    r8d, r8d
    js      .prep
    mov     r9d, r8d
    mov     r10d, esi
    call    sift_int
    dec     r8d
    jmp     .build
.prep:
    mov     r8d, esi
    dec     r8d
.extract:
    test    r8d, r8d
    jle     .done
    mov     eax, [rdi]
    mov     ecx, [rdi + r8*4]
    mov     [rdi], ecx
    mov     [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    sift_int
    dec     r8d
    jmp     .extract
.done:
    pop     rbx
    ret

global countTrapezoids
countTrapezoids:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, esi               ; n
    mov     r13, rdi                ; points
    lea     r14, [rel ys]

    ; 取出所有 y
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    mov     rax, [r13 + rcx*8]
    mov     eax, [rax + 4]
    mov     [r14 + rcx*4], eax
    inc     ecx
    jmp     .copy
.copied:
    mov     rdi, r14
    mov     esi, r12d
    call    sort_ints

    xor     ecx, ecx                ; i
    xor     r8, r8                  ; s = 之前所有组的边数之和（mod）
    xor     r9, r9                  ; ans
    mov     r10, 1000000007

.group:
    cmp     ecx, r12d
    jge     .done
    mov     eax, [r14 + rcx*4]
    mov     edx, ecx
.count:
    cmp     edx, r12d
    jge     .count_done
    cmp     [r14 + rdx*4], eax
    jne     .count_done
    inc     edx
    jmp     .count
.count_done:
    sub     edx, ecx                ; v
    mov     r11d, edx
    add     ecx, edx                ; i 跳到下一组

    ; t = v*(v-1)/2，然后取模
    movsxd  rax, r11d
    mov     rdx, rax
    dec     rdx
    imul    rax, rdx
    shr     rax, 1
    xor     edx, edx
    div     r10
    mov     r11, rdx                ; t mod MOD

    ; ans = (ans + s*t) mod MOD
    mov     rax, r8
    imul    rax, r11
    add     rax, r9
    xor     edx, edx
    div     r10
    mov     r9, rdx

    ; s = (s + t) mod MOD
    mov     rax, r8
    add     rax, r11
    xor     edx, edx
    div     r10
    mov     r8, rdx
    jmp     .group

.done:
    mov     eax, r9d
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
