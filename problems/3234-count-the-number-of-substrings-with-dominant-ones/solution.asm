; LeetCode 3234. Count the Number of Substrings With Dominant Ones
; int numberOfSubstrings(char *s)
; 枚举每个起点 i，跳过开头的全 1 段后按“零的组”跳跃统计：
; 若当前子串有 z 个 0、o 个 1，则需 o >= z*z。由于 z*z 超过 n 后
; 不可能再满足，每个起点最多处理 O(sqrt(n)) 个零组。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
nz_buf:
    resd 100005

section .text
global numberOfSubstrings
numberOfSubstrings:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    xor     r13d, r13d              ; n = 0
.scan:
    cmp     byte [r12 + r13], 0
    je      .scan_done
    inc     r13d
    jmp     .scan
.scan_done:
    lea     r14, [rel nz_buf]
    mov     eax, r13d
    mov     dword [r14 + rax*4], eax    ; nz[n] = n
    mov     ecx, r13d
    dec     ecx
.back:
    test    ecx, ecx
    js      .back_done
    cmp     byte [r12 + rcx], '0'
    jne     .not_zero
    mov     dword [r14 + rcx*4], ecx
    jmp     .back_next
.not_zero:
    mov     eax, dword [r14 + rcx*4 + 4]
    mov     dword [r14 + rcx*4], eax
.back_next:
    dec     ecx
    jmp     .back
.back_done:
    xor     r15, r15                ; answer
    xor     ebx, ebx                ; i = 0

.outer:
    cmp     ebx, r13d
    jge     .done
    mov     ecx, dword [r14 + rbx*4]    ; j = 第一个 >= i 的 0
    mov     eax, ecx
    sub     eax, ebx
    movsxd  rax, eax
    add     r15, rax                ; 以 i 开头的全 1 子串
    mov     r8, rax                 ; ones_before = 首个 0 之前的 1 个数
    xor     r9d, r9d                ; zeros = 0

.zero_loop:
    cmp     ecx, r13d
    jge     .next_i
    inc     r9d
    lea     edx, [rcx + 1]
    cmp     edx, r13d
    jge     .no_next
    mov     edx, dword [r14 + rdx*4]    ; nj = 下一个 0
    jmp     .have_nj
.no_next:
    mov     edx, r13d
.have_nj:
    mov     eax, edx
    sub     eax, ecx
    dec     eax                     ; run = nj - j - 1
    mov     r10d, r9d
    imul    r10d, r10d              ; z * z
    movsxd  r10, r10d
    sub     r10, r8                 ; need = z*z - ones
    jns     .need_ok
    xor     r10d, r10d
.need_ok:
    movsxd  r11, eax                ; run
    cmp     r10, r11
    jg      .no_contrib
    sub     r11, r10
    inc     r11
    add     r15, r11
.no_contrib:
    movsxd  rax, eax
    add     r8, rax                 ; ones_before += run
    mov     ecx, edx                ; j = nj
    mov     r10d, r9d
    imul    r10d, r10d
    cmp     r10d, r13d
    jle     .zero_loop

.next_i:
    inc     ebx
    jmp     .outer

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
