; LeetCode 1953. Maximum Number of Weeks for Which You Can Work
; long long numberOfWeeks(int *milestones, int milestonesSize)
; 设总和为 total、最大值为 max。若 max > (total - max) + 1，则最多的
; 项目无法被完全间隔开，答案为 2 * (total - max) + 1；否则可以全部完成。
;
; System V AMD64 ABI: rdi = milestones, esi = milestonesSize, 返回值 rax

default rel

section .text
global numberOfWeeks
numberOfWeeks:
    xor     r8, r8                  ; total
    xor     r9, r9                  ; max
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .calc
    movsxd  rax, dword [rdi + rcx*4]
    add     r8, rax
    cmp     rax, r9
    jle     .next
    mov     r9, rax
.next:
    inc     ecx
    jmp     .loop

.calc:
    mov     rax, r8
    sub     rax, r9                 ; rest = total - max
    lea     rcx, [rax + 1]
    cmp     r9, rcx
    jle     .total
    lea     rax, [rax*2 + 1]
    ret
.total:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
