; LeetCode 2551. Put Marbles in Bags
; long long putMarbles(int* weights, int weightsSize, int k)
;
; 每种切法的总代价差 = 所选的 k-1 条相邻缝隙的 weights[i]+weights[i+1] 之和。
; 因此答案 = 最大的 k-1 条缝隙和 - 最小的 k-1 条缝隙和。

section .bss
psum: resd 100005

section .text
global putMarbles
putMarbles:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     rbx, rdi
    mov     r12d, esi               ; n
    mov     r13d, edx               ; k
    cmp     r13d, 1
    jg      .go
    xor     eax, eax
    jmp     .ret
.go:
    ; psum[i] = w[i] + w[i+1]
    lea     rdi, [rel psum]
    mov     ecx, 0
    mov     r14d, r12d
    dec     r14d                    ; n-1
.b:
    cmp     ecx, r14d
    jge     .bd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    add     edx, [rbx + rax*4 + 4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .b
.bd:
    lea     rdi, [rel psum]
    mov     esi, r14d
    call    sort_i32
    ; 最小 k-1 个之和 -> r10，最大 k-1 个之和 -> rsi
    lea     rdi, [rel psum]
    xor     r10, r10
    xor     rsi, rsi
    mov     r9d, r13d
    dec     r9d                     ; k-1
    xor     ecx, ecx
.lo:
    cmp     ecx, r9d
    jge     .lod
    movsxd  rdx, ecx
    movsxd  r8, [rdi + rdx*4]
    add     r10, r8
    inc     ecx
    jmp     .lo
.lod:
    xor     ecx, ecx
.hi:
    cmp     ecx, r9d
    jge     .hid
    mov     edx, r14d
    dec     edx
    sub     edx, ecx
    movsxd  rdx, edx
    movsxd  r8, [rdi + rdx*4]
    add     rsi, r8
    inc     ecx
    jmp     .hi
.hid:
    mov     rax, rsi
    sub     rax, r10
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_i32:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, r12d
    sar     r13d, 1
.build:
    dec     r13d
    js      .bd
    mov     r14d, r13d
    mov     r15d, r12d
    call    .sift
    jmp     .build
.bd:
    mov     r13d, r12d
    dec     r13d
.sort:
    cmp     r13d, 0
    jle     .done
    movsxd  rax, r13d
    mov     ecx, [rbx]
    mov     edx, [rbx + rax*4]
    mov     [rbx], edx
    mov     [rbx + rax*4], ecx
    mov     r14d, 0
    mov     r15d, r13d
    call    .sift
    dec     r13d
    jmp     .sort
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.sift:
    mov     eax, r14d
    add     eax, eax
    inc     eax
    cmp     eax, r15d
    jge     .sret
    mov     r8d, eax
    lea     ecx, [rax + 1]
    cmp     ecx, r15d
    jge     .noc
    movsxd  rdx, eax
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, ecx
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .noc
    mov     r8d, ecx
.noc:
    movsxd  rdx, r14d
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, r8d
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .sret
    movsxd  rdx, r14d
    mov     ecx, [rbx + rdx*4]
    mov     [rbx + rdx*4], r10d
    movsxd  rdx, r8d
    mov     [rbx + rdx*4], ecx
    mov     r14d, r8d
    jmp     .sift
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

section .note.GNU-stack noalloc noexec nowrite progbits
