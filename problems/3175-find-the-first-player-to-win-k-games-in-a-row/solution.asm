; LeetCode 3175. Find the First Player to Win K Games in a Row
; int findWinningPlayer(int* skills, int skillsSize, int k)
;
default rel

section .text
global findWinningPlayer
findWinningPlayer:
    xor     eax, eax
    xor     r8d, r8d
    mov     ecx, 1
.lp:
    cmp     ecx, esi
    jge     .done
    movsxd  r9, eax
    movsxd  r10, ecx
    mov     r11d, [rdi + r9*4]
    cmp     r11d, [rdi + r10*4]
    jle     .lose
    inc     r8d
    jmp     .chk
.lose:
    mov     eax, ecx
    mov     r8d, 1
.chk:
    cmp     r8d, edx
    jge     .done
    inc     ecx
    jmp     .lp
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
