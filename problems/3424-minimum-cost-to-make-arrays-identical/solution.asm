; LeetCode 3424. Minimum Cost to Make Arrays Identical
; long long minCost(int *arr, int arrSize, int *brr, int brrSize, int k)
; 两种方案取较小值：
;   1. 不动 brr，代价 Σ |arr[i] - brr[i]|；
;   2. 花 k 把 brr 任意重排（最优是排序后一一对应），
;      代价 k + Σ |sorted(arr)[i] - sorted(brr)[i]|。
; 长度不同则无法相同，返回 -1。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = brr, ecx = brrSize,
;                     r8d = k

default rel

section .bss
align 8
mc_a:
    resq 100005
mc_b:
    resq 100005

section .text
global minCost
minCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16
    mov     r12, rdi                    ; arr
    mov     r13, rdx                    ; brr
    mov     r14d, esi                   ; n
    cmp     esi, ecx
    jne     .impossible
    movsxd  r15, r8d                    ; k
    lea     rbx, [rel mc_a]
    lea     rbp, [rel mc_b]
    xor     ecx, ecx
.copy:
    cmp     ecx, r14d
    jge     .copied
    movsxd  rax, dword [r12 + rcx * 4]
    mov     qword [rbx + rcx * 8], rax
    movsxd  rax, dword [r13 + rcx * 4]
    mov     qword [rbp + rcx * 8], rax
    inc     ecx
    jmp     .copy
.copied:
    ; 方案 1
    xor     r8, r8
    xor     ecx, ecx
.c1:
    cmp     ecx, r14d
    jge     .c1_done
    movsxd  rax, dword [r12 + rcx * 4]
    movsxd  rdx, dword [r13 + rcx * 4]
    sub     rax, rdx
    mov     rsi, rax
    sar     rsi, 63
    xor     rax, rsi
    sub     rax, rsi                    ; |差值|
    add     r8, rax
    inc     ecx
    jmp     .c1
.c1_done:
    mov     qword [rsp], r8             ; cost1
    mov     rdi, rbx
    mov     esi, r14d
    call    hs64
    mov     rdi, rbp
    mov     esi, r14d
    call    hs64
    mov     r8, r15                     ; cost2 = k
    xor     ecx, ecx
.c2:
    cmp     ecx, r14d
    jge     .c2_done
    mov     rax, qword [rbx + rcx * 8]
    mov     rdx, qword [rbp + rcx * 8]
    sub     rax, rdx
    mov     rsi, rax
    sar     rsi, 63
    xor     rax, rsi
    sub     rax, rsi
    add     r8, rax
    inc     ecx
    jmp     .c2
.c2_done:
    mov     rax, qword [rsp]
    cmp     r8, rax
    jg      .out
    mov     rax, r8
    jmp     .out
.impossible:
    mov     rax, -1
.out:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; hs64: 升序堆排序，rdi = qword 数组，esi = 元素个数
hs64:
    push    rbx
    mov     r11d, esi
    cmp     r11d, 2
    jl      .hdone
    mov     ebx, r11d
    sar     ebx, 1
    dec     ebx
.hbuild:
    js      .hext_start
    mov     r9d, ebx
    mov     r10d, r11d
    call    hs64_sift
    dec     ebx
    jmp     .hbuild
.hext_start:
    mov     ebx, r11d
    dec     ebx
.hext:
    test    ebx, ebx
    jle     .hdone
    mov     rax, qword [rdi]
    mov     rcx, qword [rdi + rbx * 8]
    mov     qword [rdi], rcx
    mov     qword [rdi + rbx * 8], rax
    xor     r9d, r9d
    mov     r10d, ebx
    call    hs64_sift
    dec     ebx
    jmp     .hext
.hdone:
    pop     rbx
    ret

; rdi = 数组，r9d = 下沉起点，r10d = 堆大小
hs64_sift:
.sloop:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .sret
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .schild
    mov     rcx, qword [rdi + rax * 8]
    mov     rsi, qword [rdi + rdx * 8]
    cmp     rsi, rcx
    jle     .schild
    mov     eax, edx
.schild:
    mov     rcx, qword [rdi + rax * 8]
    mov     rdx, qword [rdi + r9 * 8]
    cmp     rcx, rdx
    jle     .sret
    mov     qword [rdi + r9 * 8], rcx
    mov     qword [rdi + rax * 8], rdx
    mov     r9d, eax
    jmp     .sloop
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
