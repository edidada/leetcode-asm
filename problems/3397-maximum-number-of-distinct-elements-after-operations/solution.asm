; LeetCode 3397. Maximum Number of Distinct Elements After Operations
; int maxDistinctElements(int *nums, int numsSize, int k)
; 排序后贪心：每个元素尽量取“比上一个已用值大 1”的最小可用值，
; 并且该值不能超过 nums[i] + k；若超过则这个元素只能放弃。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 8
mde_arr:
    resq 100005

section .text
global maxDistinctElements
maxDistinctElements:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi                   ; n
    movsxd  r13, edx                    ; k
    lea     r14, [rel mde_arr]
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    movsxd  rax, dword [rdi + rcx * 4]
    mov     qword [r14 + rcx * 8], rax
    inc     ecx
    jmp     .copy
.copied:
    mov     rdi, r14
    mov     esi, r12d
    call    hs64
    mov     r15, 0x8000000000000000     ; last = 最小整数（尚未使用）
    xor     ebx, ebx                    ; 计数
    xor     ebp, ebp                    ; i
.loop:
    cmp     ebp, r12d
    jge     .done
    mov     r8, qword [r14 + rbp * 8]   ; v
    mov     r9, r8
    sub     r9, r13                     ; lo = v - k
    lea     r10, [r15 + 1]              ; last + 1
    cmp     r10, r9
    jg      .cand_ready
    mov     r10, r9                     ; cand = max(lo, last + 1)
.cand_ready:
    lea     r11, [r8 + r13]             ; hi = v + k
    cmp     r10, r11
    jg      .next                       ; 无法在 [v-k, v+k] 中取到不重复值
    inc     ebx
    mov     r15, r10
.next:
    inc     ebp
    jmp     .loop
.done:
    mov     eax, ebx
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
