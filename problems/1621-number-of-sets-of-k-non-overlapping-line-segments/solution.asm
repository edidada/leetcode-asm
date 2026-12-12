; LeetCode 1621. Number of Sets of K Non-Overlapping Line Segments
; int numberOfSets(int n, int k)
;
; 答案 = C(n + k - 1, 2k) mod 1e9+7

section .bss
c21: resq 2005

section .text
global numberOfSets
numberOfSets:
    push    rbx
    lea     r8, [rel c21]
    mov     ecx, edi
    add     ecx, esi
    dec     ecx                      ; rows = n + k - 1
    mov     r9d, esi
    add     r9d, r9d                 ; cols = 2k
    ; 初始化
    xor     eax, eax
.z:
    cmp     eax, r9d
    jg      .zd
    movsxd  rdx, eax
    mov     qword [r8 + rdx*8], 0
    inc     eax
    jmp     .z
.zd:
    mov     qword [r8], 1
    mov     r10d, 1                  ; i
.i:
    cmp     r10d, ecx
    jg      .id
    mov     eax, r10d
    cmp     eax, r9d
    jle     .cap
    mov     eax, r9d
.cap:
    mov     ebx, eax                 ; j 上限
.j:
    test    ebx, ebx
    jz      .jd
    movsxd  rdx, ebx
    mov     rax, [r8 + rdx*8]
    mov     r11d, ebx
    dec     r11d
    movsxd  r11, r11d
    add     rax, [r8 + r11*8]
    mov     r11, 1000000007
    xor     edx, edx
    div     r11
    mov     rax, rdx                 ; 余数
    movsxd  rdx, ebx
    mov     [r8 + rdx*8], rax
    dec     ebx
    jmp     .j
.jd:
    inc     r10d
    jmp     .i
.id:
    movsxd  rdx, r9d
    mov     rax, [r8 + rdx*8]
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
