; LeetCode 3629. Minimum Jumps to Reach End via Prime Teleportation
; int minJumps(int *nums, int numsSize)
; 可以走相邻下标，或在 nums[i] 为素数 p 时传送到任意 nums[j] % p == 0 的下标 j。
;
; 先对每个 nums[j] 做质因数分解，把 j 挂到对应素因子的桶里。
; BFS 时，若当前值 nums[i] 是素数 p，就遍历桶 p（之后清空该桶，避免重复扫描）。
; 每个桶只会被展开一次，总复杂度接近线性。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 8
head:   resd 1000001
bnext:  resd 1000005
bidx:   resd 1000005
dist:   resd 100005
queue:  resd 100005

section .text
; edi = v，返回 eax = 1 表示素数
is_prime:
    mov     r8d, edi
    cmp     r8d, 2
    jl      .no
    je      .yes
    test    r8d, 1
    jz      .no
    mov     ecx, 3
.loop:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, r8d
    jg      .yes
    mov     eax, r8d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .no
    add     ecx, 2
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global minJumps
minJumps:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi               ; n
    mov     r13, rdi                ; nums
    lea     r14, [rel head]
    lea     r15, [rel bnext]
    lea     rbp, [rel bidx]

    ; head[] = -1
    mov     rdi, r14
    mov     eax, -1
    mov     ecx, 1000001
    rep stosd

    ; 质因数分解建桶
    xor     r8d, r8d                ; 桶条目计数
    xor     r9d, r9d                ; j
.factor_j:
    cmp     r9d, r12d
    jge     .built
    mov     r10d, [r13 + r9*4]      ; v
    mov     r11d, 2
.factor:
    mov     eax, r11d
    imul    eax, r11d
    cmp     eax, r10d
    jg      .residual
    mov     eax, r10d
    xor     edx, edx
    div     r11d
    test    edx, edx
    jnz     .next_div
    ; 把 j 加入素因子 r11 的桶
    mov     ecx, r11d
    mov     eax, [r14 + rcx*4]
    mov     [r15 + r8*4], eax
    mov     [rbp + r8*4], r9d
    mov     [r14 + rcx*4], r8d
    inc     r8d
.div_power:
    mov     eax, r10d
    xor     edx, edx
    div     r11d
    test    edx, edx
    jnz     .next_div
    mov     r10d, eax
    jmp     .div_power
.next_div:
    inc     r11d
    jmp     .factor
.residual:
    cmp     r10d, 1
    jle     .next_j
    mov     ecx, r10d
    mov     eax, [r14 + rcx*4]
    mov     [r15 + r8*4], eax
    mov     [rbp + r8*4], r9d
    mov     [r14 + rcx*4], r8d
    inc     r8d
.next_j:
    inc     r9d
    jmp     .factor_j
.built:

    ; dist[] = -1
    lea     rdi, [rel dist]
    mov     eax, -1
    mov     ecx, r12d
    rep stosd
    lea     rdx, [rel dist]
    mov     dword [rdx], 0

    lea     rdx, [rel queue]
    mov     dword [rdx], 0
    xor     ebx, ebx                ; 队头
    mov     r11d, 1                 ; 队尾

.bfs:
    cmp     ebx, r11d
    jge     .unreach
    lea     rdx, [rel queue]
    mov     eax, [rdx + rbx*4]
    inc     ebx
    lea     edx, [r12 - 1]
    cmp     eax, edx
    je      .found
    mov     r9d, eax                ; i

    ; 左邻
    mov     ecx, eax
    dec     ecx
    js      .no_left
    lea     rdx, [rel dist]
    cmp     dword [rdx + rcx*4], -1
    jne     .no_left
    mov     esi, [rdx + r9*4]
    inc     esi
    mov     [rdx + rcx*4], esi
    lea     rdx, [rel queue]
    mov     [rdx + r11*4], ecx
    inc     r11d
.no_left:

    ; 右邻
    mov     ecx, r9d
    inc     ecx
    cmp     ecx, r12d
    jge     .no_right
    lea     rdx, [rel dist]
    cmp     dword [rdx + rcx*4], -1
    jne     .no_right
    mov     esi, [rdx + r9*4]
    inc     esi
    mov     [rdx + rcx*4], esi
    lea     rdx, [rel queue]
    mov     [rdx + r11*4], ecx
    inc     r11d
.no_right:

    ; 素数传送
    mov     edi, [r13 + r9*4]
    call    is_prime
    test    eax, eax
    jz      .bfs

    mov     ecx, [r13 + r9*4]       ; p
    mov     r8d, [r14 + rcx*4]      ; 链表头
    mov     dword [r14 + rcx*4], -1
.list:
    cmp     r8d, -1
    je      .bfs
    mov     esi, [rbp + r8*4]       ; j
    lea     rdx, [rel dist]
    cmp     dword [rdx + rsi*4], -1
    jne     .list_next
    mov     r10d, [rdx + r9*4]
    inc     r10d
    mov     [rdx + rsi*4], r10d
    lea     rdx, [rel queue]
    mov     [rdx + r11*4], esi
    inc     r11d
.list_next:
    mov     r8d, [r15 + r8*4]
    jmp     .list

.found:
    lea     rdx, [rel dist]
    mov     eax, [rdx + rax*4]
    jmp     .ret
.unreach:
    mov     eax, -1

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
