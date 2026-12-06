; LeetCode 1695. Maximum Erasure Value
; int maximumUniqueSubarray(int *nums, int numsSize)
; 滑动窗口 + 最后出现位置。窗口内始终没有重复元素，用 last 数组记录每个
; 数值上一次出现的下标，右端扩张时若重复则移动左端。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

%define MAX_VALUE 10001

section .bss
align 4
last_position:
    resd MAX_VALUE

section .text
global maximumUniqueSubarray
maximumUniqueSubarray:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; numsSize
    lea     r8, [rel last_position]

    ; 清空 last 数组（存储下标 + 1）
    xor     eax, eax
    mov     rdi, r8
    mov     ecx, MAX_VALUE
    rep stosd

    xor     ebx, ebx                ; best
    xor     r9d, r9d                ; left
    xor     r10d, r10d              ; right
    xor     r11d, r11d              ; 当前窗口和

.loop:
    cmp     r10d, r13d
    jge     .done

    mov     ecx, dword [r12 + r10*4] ; v
    mov     edx, dword [r8 + rcx*4]  ; last[v] + 1
    test    edx, edx
    je      .no_duplicate
    dec     edx
    cmp     edx, r9d
    jl      .no_duplicate

.shrink:
    cmp     r9d, edx
    jg      .no_duplicate
    mov     esi, dword [r12 + r9*4]
    sub     r11d, esi
    inc     r9d
    jmp     .shrink

.no_duplicate:
    mov     eax, r10d
    inc     eax
    mov     dword [r8 + rcx*4], eax  ; 记录最新位置 + 1
    add     r11d, ecx                ; 窗口和加上 v

    cmp     r11d, ebx
    jle     .next
    mov     ebx, r11d

.next:
    inc     r10d
    jmp     .loop

.done:
    mov     eax, ebx
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
