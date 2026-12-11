; LeetCode 1642. Furthest Building You Can Reach
; int furthestBuilding(int* heights, int heightsSize, int bricks, int ladders)
;
; 把所有正向高度差降序排序并做前缀和：走过前 m 段爬升时，
; 梯子承担最大的 ladders 段，所以砖的消耗 = pre[m] - pre[min(ladders, m)]。

section .bss
df42:  resd 100005
pre42: resq 100005
cnt42: resd 1

section .text
global furthestBuilding
furthestBuilding:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp

    mov     rbx, rdi                 ; heights
    mov     r12d, esi                ; n
    mov     r13d, edx                ; bricks
    mov     r14d, ecx                ; ladders
    lea     r15, [rel df42]

    ; 收集正向差值
    xor     r8d, r8d                 ; 爬升段数
    mov     ecx, 1
.col:
    cmp     ecx, r12d
    jge     .cold
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    mov     edx, ecx
    dec     edx
    movsxd  rdx, edx
    sub     eax, [rbx + rdx*4]
    jle     .cn
    movsxd  rdx, r8d
    mov     [r15 + rdx*4], eax
    inc     r8d
.cn:
    inc     ecx
    jmp     .col
.cold:
    mov     [rel cnt42], r8d
    ; 大顶堆堆排（结果降序），sift42 会破坏 r8/r9/r10/r11
    mov     ebp, r8d
    shr     ebp, 1
    dec     ebp
.heapify:
    test    ebp, ebp
    js      .hsort
    mov     r8d, [rel cnt42]         ; sift42 会破坏 r8
    mov     edi, ebp
    mov     esi, r8d
    call    sift42
    dec     ebp
    jmp     .heapify
.hsort:
    mov     r8d, [rel cnt42]
    mov     ebp, r8d
    dec     ebp
.ss:
    test    ebp, ebp
    jle     .ssd
    movsxd  rax, ebp
    mov     edx, [r15]
    mov     r11d, [r15 + rax*4]
    mov     [r15], r11d
    mov     [r15 + rax*4], edx
    xor     edi, edi
    mov     esi, ebp
    call    sift42
    dec     ebp
    jmp     .ss
.ssd:
    mov     r8d, [rel cnt42]
    ; 前缀和
    lea     r9, [rel pre42]
    mov     qword [r9], 0
    xor     ecx, ecx
.ps:
    cmp     ecx, r8d
    jge     .psd
    movsxd  rax, ecx
    mov     eax, [r15 + rax*4]
    cdqe
    movsxd  rdx, ecx
    add     rax, [r9 + rdx*8]
    inc     rdx
    mov     [r9 + rdx*8], rax
    inc     ecx
    jmp     .ps
.psd:
    ; 逐段结算
    xor     r10d, r10d               ; 已遇到爬升段数 m
    mov     ecx, 1
.walk:
    cmp     ecx, r12d
    jge     .done
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    mov     edx, ecx
    dec     edx
    movsxd  rdx, edx
    sub     eax, [rbx + rdx*4]
    jle     .wn
    inc     r10d
    ; 砖消耗 = pre[m] - pre[min(ladders, m)]
    mov     r11d, r14d
    cmp     r11d, r10d
    jle     .ml
    mov     r11d, r10d
.ml:
    movsxd  r11, r11d
    movsxd  rdx, r10d
    mov     rax, [r9 + rdx*8]
    sub     rax, [r9 + r11*8]
    movsxd  rdx, r13d
    cmp     rax, rdx
    jle     .wn
    mov     eax, ecx
    dec     eax
    jmp     .ret
.wn:
    inc     ecx
    jmp     .walk
.done:
    mov     eax, r12d
    dec     eax
.ret:
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; edi = 起点，esi = 堆大小；对 df42 做下沉（大顶堆）
sift42:
    push    rbx
    push    r12
    lea     r8, [rel df42]
    mov     ebx, edi
.lp:
    mov     r10d, ebx
    add     r10d, r10d
    inc     r10d
    cmp     r10d, esi
    jge     .d
    mov     r11d, r10d
    inc     r11d
    cmp     r11d, esi
    jge     .nc
    movsxd  rax, r10d
    mov     eax, [r8 + rax*4]
    movsxd  rdx, r11d
    cmp     eax, [r8 + rdx*4]
    jge     .nc
    mov     r10d, r11d
.nc:
    movsxd  rax, ebx
    mov     eax, [r8 + rax*4]
    movsxd  rdx, r10d
    cmp     eax, [r8 + rdx*4]
    jge     .d
    movsxd  rax, ebx
    mov     r12d, [r8 + rax*4]
    movsxd  rdx, r10d
    mov     edx, [r8 + rdx*4]
    mov     [r8 + rax*4], edx
    movsxd  rdx, r10d
    mov     [r8 + rdx*4], r12d
    mov     ebx, r10d
    jmp     .lp
.d:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
