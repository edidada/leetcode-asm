; LeetCode 2187. Minimum Time to Complete Trips
; long long minimumTime(int* time, int timeSize, int totalTrips)
;
; 二分时间 t：总班次 = Σ t / time[i]，判断是否 >= totalTrips。

section .text
global minimumTime
minimumTime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi
    mov     r12d, esi                ; m
    movsxd  r13, edx                ; totalTrips
    ; hi = min(time) * totalTrips
    movsxd  r14, dword [rbx]         ; min time
    mov     ecx, 1
.mn:
    cmp     ecx, r12d
    jge     .mnd
    movsxd  rax, ecx
    movsxd  rdx, dword [rbx + rax*4]
    cmp     rdx, r14
    jge     .nxt
    mov     r14, rdx
.nxt:
    inc     ecx
    jmp     .mn
.mnd:
    imul    r14, r13                 ; hi
    mov     r15, 1                   ; lo
.bs:
    cmp     r15, r14
    jge     .bsd
    mov     rax, r15
    add     rax, r14
    shr     rax, 1                   ; mid
    xor     r8, r8
    xor     ecx, ecx
.chk:
    cmp     ecx, r12d
    jge     .chkd
    movsxd  rdx, ecx
    movsxd  r9, dword [rbx + rdx*4]
    mov     r10, rax
    xor     edx, edx
    div     r9                       ; rax / time[i]
    add     r8, rax
    mov     rax, r10
    inc     ecx
    jmp     .chk
.chkd:
    cmp     r8, r13
    jge     .lower
    mov     r15, rax
    inc     r15
    jmp     .bs
.lower:
    mov     r14, rax
    jmp     .bs
.bsd:
    mov     rax, r15
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
