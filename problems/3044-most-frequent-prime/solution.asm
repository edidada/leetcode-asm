; LeetCode 3044. Most Frequent Prime
; int mostFrequentPrime(int **mat, int matSize, int *matColSize)
; 从每个格子出发，沿 8 个方向不断拼接数字，统计大于 10 的素数出现次数，
; 返回出现次数最多的素数；次数相同返回较大的素数。
;
; System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize, 返回值 eax

default rel

section .bss
align 4
mfp_counts:
    resd    1000000

section .rodata
align 4
mfp_dx:
    dd      1, 1, 0, -1, -1, -1, 0, 1
mfp_dy:
    dd      0, 1, 1, 1, 0, -1, -1, -1

section .text
global mostFrequentPrime
mostFrequentPrime:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12, rdi                ; mat
    mov     r13d, esi               ; 行数
    mov     r14d, dword [rdx]       ; 列数

    lea     rdi, [rel mfp_counts]
    xor     eax, eax
    mov     ecx, 1000000
    rep     stosd                   ; 清空计数表

    xor     ebp, ebp                ; 最大频次
    mov     ebx, -1                 ; 对应的素数
    xor     r15d, r15d              ; 行

.row_loop:
    cmp     r15d, r13d
    jge     .finish
    mov     dword [rsp], 0          ; 列
.col_loop:
    mov     eax, dword [rsp]
    cmp     eax, r14d
    jge     .next_row
    mov     dword [rsp + 4], 0      ; 方向
.dir_loop:
    cmp     dword [rsp + 4], 8
    jge     .next_col

    mov     eax, dword [rsp + 4]
    lea     rdx, [rel mfp_dx]
    mov     ecx, dword [rdx + rax*4]
    lea     rdx, [rel mfp_dy]
    mov     edx, dword [rdx + rax*4]

    mov     eax, r15d
    add     eax, ecx
    mov     dword [rsp + 8], eax    ; 当前行
    mov     eax, dword [rsp]
    add     eax, edx
    mov     dword [rsp + 12], eax   ; 当前列

    mov     rax, qword [r12 + r15*8]
    mov     edx, dword [rsp]
    mov     eax, dword [rax + rdx*4]
    mov     dword [rsp + 16], eax   ; 初始数字

.walk:
    cmp     dword [rsp + 8], 0
    jl      .dir_done
    mov     eax, dword [rsp + 8]
    cmp     eax, r13d
    jge     .dir_done
    cmp     dword [rsp + 12], 0
    jl      .dir_done
    mov     eax, dword [rsp + 12]
    cmp     eax, r14d
    jge     .dir_done

    mov     eax, dword [rsp + 8]
    mov     rax, qword [r12 + rax*8]
    mov     edx, dword [rsp + 12]
    mov     edx, dword [rax + rdx*4]
    mov     eax, dword [rsp + 16]
    imul    eax, eax, 10
    add     eax, edx
    mov     dword [rsp + 16], eax   ; 拼接一位

    cmp     eax, 10
    jle     .advance                ; 只统计大于 10 的数
    mov     edi, eax
    call    mfp_is_prime
    test    eax, eax
    jz      .advance

    mov     eax, dword [rsp + 16]
    lea     rdx, [rel mfp_counts]
    inc     dword [rdx + rax*4]
    mov     ecx, dword [rdx + rax*4]
    cmp     ecx, ebp
    jg      .update
    jl      .advance
    cmp     eax, ebx
    jle     .advance
.update:
    mov     ebp, ecx
    mov     ebx, eax

.advance:
    mov     eax, dword [rsp + 4]
    lea     rdx, [rel mfp_dx]
    mov     ecx, dword [rdx + rax*4]
    add     dword [rsp + 8], ecx
    lea     rdx, [rel mfp_dy]
    mov     ecx, dword [rdx + rax*4]
    add     dword [rsp + 12], ecx
    jmp     .walk

.dir_done:
    inc     dword [rsp + 4]
    jmp     .dir_loop
.next_col:
    inc     dword [rsp]
    jmp     .col_loop
.next_row:
    inc     r15d
    jmp     .row_loop

.finish:
    mov     eax, ebx
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; edi = value -> eax = 1 表示素数
mfp_is_prime:
    push    rbx
    cmp     edi, 2
    jl      .no
    mov     ebx, edi
    mov     ecx, 2
.loop:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, ebx
    jg      .yes
    mov     eax, ebx
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .no
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    pop     rbx
    ret
.no:
    xor     eax, eax
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
