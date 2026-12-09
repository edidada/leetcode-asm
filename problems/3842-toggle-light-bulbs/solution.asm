; LeetCode 3842. Toggle Light Bulbs
; int *toggleLightBulbs(int *bulbs, int bulbsSize, int *returnSize)
; 1..100 号灯初始全灭，逐个开关翻转，最后按编号升序输出仍亮着的灯。
;
; System V AMD64 ABI: rdi = bulbs, esi = bulbsSize, rdx = returnSize

default rel

section .bss
align 4
tb_on:      resd 101
tb_res:     resd 101

section .text
global toggleLightBulbs
toggleLightBulbs:
    push    rbx
    mov     r10, rdx                ; returnSize
    lea     r11, [rel tb_on]
    xor     eax, eax
.clr:
    cmp     eax, 101
    jge     .toggle
    mov     dword [r11 + rax*4], 0
    inc     eax
    jmp     .clr
.toggle:
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .collect
    movsxd  rax, dword [rdi + rcx*4]
    mov     edx, dword [r11 + rax*4]
    xor     edx, 1
    mov     dword [r11 + rax*4], edx
    inc     ecx
    jmp     .loop
.collect:
    lea     r9, [rel tb_res]
    xor     ebx, ebx                ; 计数器
    mov     ecx, 1
.pick:
    cmp     ecx, 100
    jg      .fin
    movsxd  rax, ecx
    cmp     dword [r11 + rax*4], 0
    je      .pnext
    movsxd  rax, ebx
    mov     dword [r9 + rax*4], ecx
    inc     ebx
.pnext:
    inc     ecx
    jmp     .pick
.fin:
    mov     dword [r10], ebx
    mov     rax, r9
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits