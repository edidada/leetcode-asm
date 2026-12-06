; LeetCode 1788. Maximize the Beauty of the Garden
; int maximumBeauty(int *flowers, int flowersSize)
; 合法花园要求左右端点值相同。中间的负数花可以移除，因此内部分数只累加正数。
; 记录每种值第一次出现时的正数前缀和 Q，之后再次遇到该值时候选为
;   P - Q + 2 * v
; 其中 P 是当前的正数前缀和。取所有候选的最大值。
;
; System V AMD64 ABI: rdi = flowers, esi = flowersSize, 返回值 eax

default rel

section .bss
align 4
beauty_first:
    resd 20001                      ; 值域 [-10^4, 10^4]

section .text
global maximumBeauty
maximumBeauty:
    lea     r8, [rel beauty_first]
    xor     ecx, ecx
.init:
    cmp     ecx, 20001
    jge     .scan_init
    mov     dword [r8 + rcx*4], 0x7fffffff
    inc     ecx
    jmp     .init

.scan_init:
    xor     r9d, r9d                ; 正数前缀和 P
    xor     r10d, r10d              ; i
    mov     r11d, 0x80000000        ; ans = INT_MIN

.scan:
    cmp     r10d, esi
    jge     .done
    mov     eax, dword [rdi + r10*4] ; v
    mov     ecx, eax
    add     ecx, 10000               ; 映射到 0..20000
    mov     edx, dword [r8 + rcx*4]
    cmp     edx, 0x7fffffff
    je      .first

    ; 候选 = P - Q + 2v
    mov     ecx, r9d
    sub     ecx, edx
    add     ecx, eax
    add     ecx, eax
    cmp     ecx, r11d
    jle     .after
    mov     r11d, ecx
    jmp     .after

.first:
    ; Q = P + max(v, 0)
    mov     edx, r9d
    test    eax, eax
    jle     .no_positive
    add     edx, eax
.no_positive:
    mov     dword [r8 + rcx*4], edx

.after:
    test    eax, eax
    jle     .next
    add     r9d, eax
.next:
    inc     r10d
    jmp     .scan

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
