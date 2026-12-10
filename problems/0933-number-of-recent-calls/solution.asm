; LeetCode 933. Number of Recent Calls
; RecentCounter* recentCounterCreate(void)
; int recentCounterPing(RecentCounter* obj, int t)
; void recentCounterFree(RecentCounter* obj)
;
; 用一个静态计数器对象，ping 时把时间戳写进数组并统计 [t-3000, t] 内的个数。

%define MAXP 20000

section .bss
align 8
calls: resd MAXP
state: resd 1

section .text
global recentCounterCreate
recentCounterCreate:
    lea     rax, [rel state]
    mov     dword [rax], 0
    ret

global recentCounterPing
recentCounterPing:
    lea     r8, [rel state]
    mov     eax, [r8]          ; 已记录数
    lea     rcx, [rel calls]
    movsxd  rdx, eax
    mov     [rcx + rdx*4], esi
    inc     eax
    mov     [r8], eax
    ; 统计 >= t-3000
    mov     r9d, esi
    sub     r9d, 3000
    xor     r10d, r10d         ; 计数
    xor     edx, edx
.cnt:
    cmp     edx, eax
    jge     .done
    movsxd  r11, edx
    mov     r11d, [rcx + r11*4]
    cmp     r11d, r9d
    jl      .n
    inc     r10d
.n:
    inc     edx
    jmp     .cnt
.done:
    mov     eax, r10d
    ret

global recentCounterFree
recentCounterFree:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits