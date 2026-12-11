; LeetCode 2121. Intervals Between Identical Elements
; long long* getDistances(int* arr, int arrSize, int* returnSize)
;
; 用开放寻址哈希把相同值的下标串成链表（天然下标升序），
; 再对每组求下标前缀和，逐元素算左右两侧距离之和。

section .bss
hk21:    resd 262144
hgd21:   resd 262144
ghead21: resd 100005
gtail21: resd 100005
gcnt21:  resd 100005
nxt21:   resd 100005
res21:   resq 100005
tot21:   resq 1
suml21:  resq 1

section .text
global getDistances
getDistances:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; arr
    mov     r12d, esi                ; n
    mov     r13, rdx                 ; returnSize
    mov     [r13], r12d
    ; 清哈希表
    lea     rcx, [rel hgd21]
    xor     edx, edx
.z1:
    cmp     edx, 262144
    jge     .z1d
    movsxd  rax, edx
    mov     dword [rcx + rax*4], 0
    inc     edx
    jmp     .z1
.z1d:
    xor     r14d, r14d               ; 组数
    xor     r15d, r15d               ; i
.ins:
    cmp     r15d, r12d
    jge     .insd
    movsxd  rax, r15d
    mov     r8d, [rbx + rax*4]       ; val
    mov     eax, r8d
    imul    eax, eax, 2654435761
    shr     eax, 8
    and     eax, 262143
.slot:
    movsxd  rcx, eax
    lea     rdx, [rel hgd21]
    mov     r10d, [rdx + rcx*4]      ; gid+1，0 表示空槽
    test    r10d, r10d
    jz      .newgrp
    lea     rdx, [rel hk21]
    cmp     dword [rdx + rcx*4], r8d
    je      .found
    inc     eax
    and     eax, 262143
    jmp     .slot
.newgrp:
    lea     rdx, [rel hk21]
    mov     [rdx + rcx*4], r8d
    lea     rdx, [rel hgd21]
    lea     r10d, [r14d + 1]
    mov     [rdx + rcx*4], r10d
    lea     rdx, [rel ghead21]
    movsxd  rcx, r14d
    mov     dword [rdx + rcx*4], -1
    lea     rdx, [rel gtail21]
    mov     dword [rdx + rcx*4], -1
    lea     rdx, [rel gcnt21]
    mov     dword [rdx + rcx*4], 0
    mov     eax, r14d
    inc     r14d
    jmp     .append
.found:
    mov     eax, r10d
    dec     eax
.append:
    lea     rdx, [rel nxt21]
    movsxd  rcx, r15d
    mov     dword [rdx + rcx*4], -1
    lea     rdx, [rel ghead21]
    movsxd  r10, eax
    cmp     dword [rdx + r10*4], -1
    jne     .hashead
    mov     [rdx + r10*4], r15d
    jmp     .settail
.hashead:
    lea     rdx, [rel gtail21]
    movsxd  rcx, dword [rdx + r10*4]
    lea     rdx, [rel nxt21]
    mov     [rdx + rcx*4], r15d
.settail:
    lea     rdx, [rel gtail21]
    mov     [rdx + r10*4], r15d
    lea     rdx, [rel gcnt21]
    inc     dword [rdx + r10*4]
    inc     r15d
    jmp     .ins
.insd:
    xor     ebp, ebp                 ; gid
.gloop:
    cmp     ebp, r14d
    jge     .done
    lea     rdx, [rel gcnt21]
    movsxd  rcx, ebp
    mov     r8d, [rdx + rcx*4]       ; cnt
    ; 组内下标总和
    mov     qword [rel tot21], 0
    lea     rdx, [rel ghead21]
    movsxd  rcx, ebp
    movsxd  rax, dword [rdx + rcx*4]
.gs:
    cmp     eax, -1
    je      .gsd
    movsxd  r9, eax
    mov     r10, [rel tot21]
    add     r10, r9
    mov     [rel tot21], r10
    lea     rdx, [rel nxt21]
    movsxd  rax, dword [rdx + r9*4]
    jmp     .gs
.gsd:
    mov     qword [rel suml21], 0
    lea     rdx, [rel ghead21]
    movsxd  rcx, ebp
    movsxd  r9, dword [rdx + rcx*4]
    xor     r10d, r10d               ; p
.gw:
    cmp     r9d, -1
    je      .gwd
    movsxd  r11, r9d                 ; idx
    mov     rax, [rel suml21]
    mov     rcx, r11
    imul    rcx, r10
    sub     rcx, rax                 ; left = p*idx - sumLeft
    mov     rdx, [rel tot21]
    sub     rdx, rax
    sub     rdx, r11                 ; total - sumLeft - idx
    mov     eax, r8d
    dec     eax
    sub     eax, r10d
    movsxd  rax, eax
    imul    rax, r11
    sub     rdx, rax                 ; right
    add     rcx, rdx
    lea     rax, [rel res21]
    mov     [rax + r11*8], rcx
    mov     rax, [rel suml21]
    add     rax, r11
    mov     [rel suml21], rax
    inc     r10d
    lea     rdx, [rel nxt21]
    movsxd  r9, dword [rdx + r11*4]
    jmp     .gw
.gwd:
    inc     ebp
    jmp     .gloop
.done:
    lea     rax, [rel res21]
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
