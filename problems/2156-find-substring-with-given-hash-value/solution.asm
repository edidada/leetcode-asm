; LeetCode 2156. Find Substring With Given Hash Value
; char* subStrHash(char* s, int power, int modulo, int k, int hashValue)
;
; hash(s[i..i+k-1]) = Σ val(s[i+j]) * power^j。从右向左滚动：
; H(i-1) = val(i-1) + power*H(i) - power^k*val(i+k-1)  (mod modulo)
; 全程按非负取模，最后取命中的最小起点。

section .bss
buf56: resb 100005
pk56:  resd 1
h56:   resd 1
st56:  resd 1
best56: resd 1

section .text

; rax = rax mod r11（非负）
global subStrHash
subStrHash:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; s
    mov     r12d, esi                ; power
    mov     r13d, edx                ; modulo
    mov     r14d, ecx                ; k
    mov     r15d, r8d                ; hashValue
    xor     eax, eax
.sl:
    cmp     byte [rbx + rax], 0
    je      .sld
    inc     eax
    jmp     .sl
.sld:
    mov     ebp, eax                 ; n
    ; pk = power^k mod modulo
    mov     r8d, 1
    xor     ecx, ecx
.pk:
    cmp     ecx, r14d
    jge     .pkd
    movsxd  rax, r8d
    movsxd  r9, r12d
    imul    rax, r9
    xor     edx, edx
    movsxd  r10, r13d
    div     r10
    mov     r8d, edx
    inc     ecx
    jmp     .pk
.pkd:
    mov     [rel pk56], r8d
    ; start = n-k，正向算 H(start)
    mov     eax, ebp
    sub     eax, r14d
    mov     [rel st56], eax
    xor     r8d, r8d                 ; h
    mov     r9d, 1                   ; pow
    xor     ecx, ecx
.h0:
    cmp     ecx, r14d
    jge     .h0d
    mov     edx, [rel st56]
    add     edx, ecx
    movsxd  rdx, edx
    movzx   eax, byte [rbx + rdx]
    sub     eax, 'a'
    inc     eax                      ; val
    movsxd  rax, eax
    movsxd  r10, r9d
    imul    rax, r10                 ; val*pow
    movsxd  r11, r8d
    add     rax, r11
    xor     edx, edx
    movsxd  r10, r13d
    div     r10
    mov     r8d, edx                 ; h
    movsxd  rax, r9d
    movsxd  r10, r12d
    imul    rax, r10
    xor     edx, edx
    movsxd  r10, r13d
    div     r10
    mov     r9d, edx                 ; pow
    inc     ecx
    jmp     .h0
.h0d:
    mov     [rel h56], r8d
    mov     dword [rel best56], -1
.chk:
    mov     eax, [rel h56]
    cmp     eax, r15d
    jne     .nxt
    mov     eax, [rel st56]
    mov     [rel best56], eax
.nxt:
    cmp     dword [rel st56], 0
    je      .done
    ; 左移一格
    dec     dword [rel st56]
    mov     eax, [rel st56]
    ; a = power*h mod m
    movsxd  rax, dword [rel h56]
    movsxd  r10, r12d
    imul    rax, r10
    xor     edx, edx
    movsxd  r10, r13d
    div     r10
    mov     r8, rdx                  ; a
    ; 加上 val(i-1)
    movsxd  rax, dword [rel st56]
    movzx   r9d, byte [rbx + rax]
    sub     r9d, 'a'
    inc     r9d
    movsxd  r9, r9d
    add     r8, r9
    mov     rax, r8
    xor     edx, edx
    movsxd  r10, r13d
    div     r10
    mov     r8, rdx                  ; t = (a + val) mod m
    ; b = pk * val(i+k-1) mod m
    mov     eax, [rel st56]
    add     eax, r14d
    movsxd  rax, eax
    movzx   r9d, byte [rbx + rax]
    sub     r9d, 'a'
    inc     r9d
    movsxd  r9, r9d
    movsxd  rax, dword [rel pk56]
    imul    rax, r9
    xor     edx, edx
    movsxd  r10, r13d
    div     r10
    ; h = t - b, 若为负则 +m
    mov     rax, r8
    sub     rax, rdx
    jge     .pos
    movsxd  r10, r13d
    add     rax, r10
.pos:
    mov     [rel h56], eax
    jmp     .chk
.done:
    mov     eax, [rel best56]
    lea     r9, [rel buf56]
    test    eax, eax
    js      .empty
    xor     ecx, ecx
.cp:
    cmp     ecx, r14d
    jge     .cpd
    mov     edx, eax
    add     edx, ecx
    movsxd  rdx, edx
    movzx   r8d, byte [rbx + rdx]
    movsxd  r10, ecx
    mov     [r9 + r10], r8b
    inc     ecx
    jmp     .cp
.cpd:
    movsxd  r10, ecx
    mov     byte [r9 + r10], 0
    mov     rax, r9
    jmp     .ret
.empty:
    mov     byte [r9], 0
    mov     rax, r9
.ret:
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
