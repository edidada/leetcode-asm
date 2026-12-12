; LeetCode 3169. Count Days Without Meetings
; int countDays(int days, int** meetings, int meetingsSize, int* meetingsColSize)
;
default rel

section .bss
align 8
cd_k:   resq 100005

section .text
global countDays
countDays:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16
    mov     r12d, edi
    mov     r13d, edx
    lea     rbx, [rel cd_k]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cpd
    movsxd  rax, ecx
    mov     rax, [rsi + rax*8]
    mov     edx, [rax]
    mov     r8d, [rax + 4]
    mov     eax, edx
    shl     rax, 32
    mov     r9d, r8d
    or      rax, r9
    movsxd  rdx, ecx
    mov     [rbx + rdx*8], rax
    inc     ecx
    jmp     .cp
.cpd:
    mov     rdi, rbx
    mov     esi, r13d
    call    sort_u64
    mov     r8, 1
    xor     r9, r9
    xor     ecx, ecx
.lp:
    cmp     ecx, r13d
    jge     .lpd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    mov     r10, rdx
    shr     r10, 32
    mov     r11d, edx
    cmp     r10, r8
    jle     .nogap
    add     r9, r10
    sub     r9, r8
.nogap:
    inc     r11
    cmp     r11, r8
    jle     .nxt
    mov     r8, r11
.nxt:
    inc     ecx
    jmp     .lp
.lpd:
    movsxd  r12, r12d
    cmp     r8, r12
    jg      .fin
    add     r9, r12
    sub     r9, r8
    inc     r9
.fin:
    mov     rax, r9
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- 内部排序：uint64 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_u64:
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
    mov     rcx, [rbx]
    mov     rdx, [rbx + rax*8]
    mov     [rbx], rdx
    mov     [rbx + rax*8], rcx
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
    mov     r9, [rbx + rdx*8]
    movsxd  rdx, ecx
    mov     r10, [rbx + rdx*8]
    cmp     r10, r9
    jbe     .noc
    mov     r8d, ecx
.noc:
    movsxd  rdx, r14d
    mov     r9, [rbx + rdx*8]
    movsxd  rdx, r8d
    mov     r10, [rbx + rdx*8]
    cmp     r10, r9
    jbe     .sret
    movsxd  rdx, r14d
    mov     rcx, [rbx + rdx*8]
    mov     [rbx + rdx*8], r10
    movsxd  rdx, r8d
    mov     [rbx + rdx*8], rcx
    mov     r14d, r8d
    jmp     .sift
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
