; LeetCode 2383. Minimum Hours of Training to Win a Competition
; int minNumberOfHours(int initialEnergy, int initialExperience,
;                      int* energy, int energySize,
;                      int* experience, int experienceSize)
;
; 能量只会被消耗：必须一开始就严格大于所有对手能量之和。
; 经验只会增长：按顺序贪心补差即可。

section .text
global minNumberOfHours
minNumberOfHours:
    xor     eax, eax                ; sumE
    xor     r10d, r10d
.e:
    cmp     r10d, ecx
    jge     .ed
    movsxd  r11, r10d
    add     eax, [rdx + r11*4]
    inc     r10d
    jmp     .e
.ed:
    sub     eax, edi
    inc     eax
    xor     r11d, r11d              ; ans
    test    eax, eax
    jle     .x
    mov     r11d, eax
.x:
    mov     eax, esi                ; cur = initialExperience
    xor     r10d, r10d
.xl:
    cmp     r10d, r9d
    jge     .xd
    movsxd  rcx, r10d
    mov     edx, [r8 + rcx*4]       ; v
    cmp     eax, edx
    jg      .sk
    mov     ecx, edx
    sub     ecx, eax
    inc     ecx
    add     r11d, ecx               ; ans += v - cur + 1
    lea     eax, [rdx + 1]
.sk:
    add     eax, edx
    inc     r10d
    jmp     .xl
.xd:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
