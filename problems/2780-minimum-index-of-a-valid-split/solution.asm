; LeetCode 2780. Minimum Index of a Valid Split
; int minimumIndex(int* nums, int numsSize)

section .text
global minimumIndex
minimumIndex:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12d, esi               ; n
    ; Boyer-Moore
    xor     r8d, r8d                ; cand
    xor     r9d, r9d                ; cnt
    xor     ecx, ecx
.bm:
    cmp     ecx, r12d
    jge     .bmd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    test    r9d, r9d
    jnz     .dec
    mov     r8d, edx
    mov     r9d, 1
    jmp     .bn
.dec:
    cmp     r8d, edx
    jne     .dd
    inc     r9d
    jmp     .bn
.dd:
    dec     r9d
.bn:
    inc     ecx
    jmp     .bm
.bmd:
    ; 统计候选总数
    xor     r10d, r10d
    xor     ecx, ecx
.tc:
    cmp     ecx, r12d
    jge     .tcd
    movsxd  rax, ecx
    cmp     [rbx + rax*4], r8d
    jne     .tn
    inc     r10d
.tn:
    inc     ecx
    jmp     .tc
.tcd:
    ; 前缀扫描
    xor     r11d, r11d              ; 前缀中候选个数
    xor     ecx, ecx
.p:
    cmp     ecx, r12d
    jge     .no
    movsxd  rax, ecx
    cmp     [rbx + rax*4], r8d
    jne     .pn
    inc     r11d
.pn:
    ; 左段长度 i+1，右段长度 n-i-1
    mov     eax, ecx
    inc     eax
    mov     edx, r11d
    add     edx, edx
    cmp     edx, eax
    jle     .nx
    mov     eax, r12d
    sub     eax, ecx
    dec     eax                     ; 右段长度
    mov     edx, r10d
    sub     edx, r11d               ; 右段候选数
    add     edx, edx
    cmp     edx, eax
    jle     .nx
    mov     eax, ecx
    jmp     .ret
.nx:
    inc     ecx
    jmp     .p
.no:
    mov     eax, -1
.ret:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
