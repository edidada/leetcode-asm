; LeetCode 3494. Find the Minimum Amount of Time to Brew Potions
; long long minTime(int *skill, int skillSize, int *mana, int manaSize)
; 药水必须连续经过所有巫师，中间不能等待。设第 j 个药水的开始时间为 S_j，
; 则 S_j = max_i (S_{j-1} + prefix[i+1]*mana[j-1] - prefix[i]*mana[j])。
; 答案为 S_{m-1} + sum(skill)*mana[m-1]。
;
; System V AMD64 ABI:
;   rdi = skill, esi = skillSize, rdx = mana, ecx = manaSize

default rel

section .bss
align 8
bp_prefix:
    resq 5005

section .text
global minTime
minTime:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; skill
    mov     r13d, esi               ; n
    mov     r14, rdx                ; mana
    mov     r15d, ecx               ; m
    test    r15d, r15d
    jle     .zero

    lea     rbx, [rel bp_prefix]
    mov     qword [rbx], 0

    xor     r9d, r9d                ; i
    xor     r11d, r11d              ; 技能前缀和
.prefix:
    cmp     r9d, r13d
    jge     .prefix_done
    movsxd  rax, r9d
    mov     ecx, [r12 + rax*4]
    add     r11d, ecx
    mov     [rbx + rax*8 + 8], r11
    inc     r9d
    jmp     .prefix
.prefix_done:

    xor     ebp, ebp                ; S = 0
    mov     r8d, 1                  ; j = 1
.mana_loop:
    cmp     r8d, r15d
    jge     .done
    mov     r10, 0x8000000000000000 ; best = INT64_MIN
    xor     r9d, r9d                ; i = 0
.inner:
    cmp     r9d, r13d
    jge     .inner_done
    movsxd  rax, r9d
    mov     rcx, [rbx + rax*8 + 8]  ; prefix[i+1]
    movsxd  rsi, r8d
    mov     edx, [r14 + rsi*4 - 4]  ; mana[j-1]
    imul    rcx, rdx
    add     rcx, rbp                ; S + prefix[i+1]*mana[j-1]
    mov     r11, [rbx + rax*8]      ; prefix[i]
    mov     edx, [r14 + rsi*4]      ; mana[j]
    imul    r11, rdx
    sub     rcx, r11                ; cand
    cmp     rcx, r10
    jle     .next_i
    mov     r10, rcx
.next_i:
    inc     r9d
    jmp     .inner
.inner_done:
    mov     rbp, r10                ; S = best
    inc     r8d
    jmp     .mana_loop

.done:
    movsxd  rax, r13d
    mov     rax, [rbx + rax*8]      ; sumSkill
    movsxd  rcx, r15d
    mov     edx, [r14 + rcx*4 - 4]
    imul    rax, rdx
    add     rax, rbp
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
