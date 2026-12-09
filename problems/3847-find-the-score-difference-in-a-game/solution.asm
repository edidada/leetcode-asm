; LeetCode 3847. Find the Score Difference in a Game
; int scoreDifference(int *nums, int numsSize)
; 逐局模拟：本局得分为奇数则交换攻守；计数器每到 6（第 6、12… 局）再交换一次；
; 然后把本局得分加给当前进攻方。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global scoreDifference
scoreDifference:
    push    rbx
    xor     r8d, r8d                ; 玩家 1 得分
    xor     r9d, r9d                ; 玩家 2 得分
    mov     r10d, 1                 ; 当前进攻方
    mov     r11d, esi               ; n
    xor     ebx, ebx                ; 局数模 6 计数器
    xor     ecx, ecx
.loop:
    cmp     ecx, r11d
    jge     .done
    mov     eax, [rdi + rcx*4]
    test    eax, 1
    jz      .sixth
    xor     r10d, 3                 ; 1 <-> 2
.sixth:
    inc     ebx
    cmp     ebx, 6
    jne     .add
    xor     ebx, ebx
    xor     r10d, 3
.add:
    cmp     r10d, 1
    jne     .p2
    movsxd  rdx, eax
    add     r8, rdx
    jmp     .next
.p2:
    movsxd  rdx, eax
    add     r9, rdx
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r8
    sub     rax, r9
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits