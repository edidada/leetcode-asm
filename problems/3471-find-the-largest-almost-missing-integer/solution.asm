; LeetCode 3471. Find the Largest Almost Missing Integer
; int largestInteger(int *nums, int numsSize, int k)
; Count in how many distinct length-k subarrays every value occurs.
; A value is almost missing when that count is exactly one.
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, return value eax

default rel

section .bss
align 4
al_count:
    resd 64
al_seen:
    resb 64

section .text
global largestInteger
largestInteger:
    lea     r8, [rel al_count]
    lea     r9, [rel al_seen]
    xor     eax, eax
.zero_count:
    cmp     eax, 64
    jge     .zero_done
    mov     dword [r8 + rax*4], 0
    mov     byte [r9 + rax], 0
    inc     eax
    jmp     .zero_count
.zero_done:

    ; number of windows = max(0, n - k + 1)
    mov     r10d, esi
    sub     r10d, edx
    inc     r10d
    jle     .none

    xor     ecx, ecx                ; window start
.window:
    cmp     ecx, r10d
    jge     .scan

    ; clear seen for 0..50
    xor     eax, eax
.clear_seen:
    cmp     eax, 63
    jg      .seen_cleared
    mov     byte [r9 + rax], 0
    inc     eax
    jmp     .clear_seen
.seen_cleared:

    lea     r11d, [rcx + rdx]       ; window end (exclusive)
    mov     eax, ecx
.inner:
    cmp     eax, r11d
    jge     .window_done
    movsxd  rsi, dword [rdi + rax*4]
    cmp     byte [r9 + rsi], 0
    jne     .inner_next
    mov     byte [r9 + rsi], 1
    inc     dword [r8 + rsi*4]
.inner_next:
    inc     eax
    jmp     .inner

.window_done:
    inc     ecx
    jmp     .window

.scan:
    mov     eax, 50
.scan_loop:
    cmp     eax, 0
    jl      .none
    cmp     dword [r8 + rax*4], 1
    je      .out
    dec     eax
    jmp     .scan_loop

.none:
    mov     eax, -1
.out:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
