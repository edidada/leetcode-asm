; LeetCode 3337. Total Characters in String After Transformations II
; int lengthAfterTransformations(char *s, int t, int *nums, int numsSize)
; 构造 26x26 转移矩阵 M，M[i][j] = 1 表示字母 i 会生成字母 j，
; 用快速幂求 M^t，再乘初始字母计数向量并求和，全部对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = s, esi = t, rdx = nums, ecx = numsSize

default rel

section .bss
align 4
tm_a:
    resd 676
tm_b:
    resd 676
tm_c:
    resd 676

section .text
global lengthAfterTransformations
lengthAfterTransformations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13d, esi               ; t
    mov     r14, rdx                ; nums

    ; 清空三个 26x26 矩阵
    lea     rdi, [rel tm_a]
    xor     eax, eax
    mov     ecx, 676
    rep stosd
    lea     rdi, [rel tm_b]
    xor     eax, eax
    mov     ecx, 676
    rep stosd
    lea     rdi, [rel tm_c]
    xor     eax, eax
    mov     ecx, 676
    rep stosd

    ; 构造转移矩阵 tm_a
    xor     ebx, ebx                ; i
.build_i:
    cmp     ebx, 26
    jge     .build_done
    mov     eax, dword [r14 + rbx*4] ; nums[i]
    xor     ecx, ecx                ; k
.build_k:
    cmp     ecx, eax
    jge     .build_next_i
    lea     edx, [rbx + 1]
    add     edx, ecx                ; j = i + 1 + k
    cmp     edx, 26
    jl      .no_wrap
    sub     edx, 26
.no_wrap:
    mov     r8d, ebx
    imul    r8d, 26
    add     r8d, edx
    lea     r9, [rel tm_a]
    mov     dword [r9 + r8*4], 1
    inc     ecx
    jmp     .build_k
.build_next_i:
    inc     ebx
    jmp     .build_i
.build_done:

    ; 单位矩阵 tm_b
    xor     ecx, ecx
.ident:
    cmp     ecx, 26
    jge     .ident_done
    mov     eax, ecx
    imul    eax, 26
    add     eax, ecx
    lea     r9, [rel tm_b]
    mov     dword [r9 + rax*4], 1
    inc     ecx
    jmp     .ident
.ident_done:

    ; 矩阵快速幂
.pow:
    test    r13d, r13d
    jle     .pow_done
    test    r13d, 1
    jz      .square

    lea     rdi, [rel tm_c]
    lea     rsi, [rel tm_b]
    lea     rdx, [rel tm_a]
    call    mat_mul
    lea     rsi, [rel tm_c]
    lea     rdi, [rel tm_b]
    mov     ecx, 676
    rep movsd

.square:
    lea     rdi, [rel tm_c]
    lea     rsi, [rel tm_a]
    lea     rdx, [rel tm_a]
    call    mat_mul
    lea     rsi, [rel tm_c]
    lea     rdi, [rel tm_a]
    mov     ecx, 676
    rep movsd
    shr     r13d, 1
    jmp     .pow
.pow_done:

    ; 对字符串中每个字符，累加 M^t 对应行的所有元素
    xor     r15d, r15d
    mov     rbx, r12
.char_loop:
    movzx   eax, byte [rbx]
    test    al, al
    jz      .char_done
    sub     eax, 'a'
    imul    eax, 26
    mov     r8d, eax
    xor     ecx, ecx
    lea     r9, [rel tm_b]
.col_loop:
    cmp     ecx, 26
    jge     .col_done
    mov     eax, r8d
    add     eax, ecx
    mov     edx, dword [r9 + rax*4]
    add     r15, rdx
    inc     ecx
    jmp     .col_loop
.col_done:
    inc     rbx
    jmp     .char_loop
.char_done:
    mov     rax, r15
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx
    mov     eax, edx

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void mat_mul(int *dst, int *x, int *y)
; dst = (x * y) mod 1e9+7，固定 26x26
; rdi = dst, rsi = x, rdx = y
mat_mul:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; dst
    mov     r13, rsi                ; x
    mov     r14, rdx                ; y
    xor     r15d, r15d              ; i

.mi:
    cmp     r15d, 26
    jge     .mdone
    xor     ebx, ebx                ; j
.mj:
    cmp     ebx, 26
    jge     .mj_next
    xor     r8d, r8d                ; sum
    xor     r9d, r9d                ; k
.mk:
    cmp     r9d, 26
    jge     .mk_done
    mov     eax, r15d
    imul    eax, 26
    add     eax, r9d
    mov     eax, dword [r13 + rax*4] ; x[i][k]
    mov     ecx, r9d
    imul    ecx, 26
    add     ecx, ebx
    mov     ecx, dword [r14 + rcx*4] ; y[k][j]
    imul    rax, rcx
    xor     edx, edx
    mov     r10, 1000000007
    div     r10
    add     r8, rdx
    inc     r9d
    jmp     .mk
.mk_done:
    mov     rax, r8
    xor     edx, edx
    mov     r10, 1000000007
    div     r10
    mov     eax, r15d
    imul    eax, 26
    add     eax, ebx
    mov     dword [r12 + rax*4], edx
    inc     ebx
    jmp     .mj
.mj_next:
    inc     r15d
    jmp     .mi
.mdone:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
