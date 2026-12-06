; LeetCode 1894. Find the Student that Will Replace the Chalk
; int chalkReplacer(int *chalk, int chalkSize, int k)
; 先求一整轮消耗的总粉笔数，k 对总和对取模（64 位），再从第一个学生开始
; 依次扣减，第一个剩余粉笔不足的学生就是答案。
;
; System V AMD64 ABI: rdi = chalk, esi = chalkSize, edx = k, 返回值 eax

default rel

section .text
global chalkReplacer
chalkReplacer:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi
    mov     r13d, esi
    mov     ebx, edx                ; k

    xor     r8, r8                  ; 总消耗
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .mod
    mov     eax, dword [r12 + rcx*4]
    add     r8, rax
    inc     ecx
    jmp     .sum

.mod:
    mov     rax, rbx
    xor     edx, edx
    div     r8
    mov     rbx, rdx                ; k %= total

    xor     ecx, ecx
.loop:
    mov     eax, dword [r12 + rcx*4]
    cmp     rax, rbx
    jg      .found
    sub     rbx, rax
    inc     ecx
    jmp     .loop

.found:
    mov     eax, ecx
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
