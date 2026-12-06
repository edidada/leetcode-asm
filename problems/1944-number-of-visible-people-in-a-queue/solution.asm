; LeetCode 1944. Number of Visible People in a Queue
; int *canSeePersonsCount(int *heights, int heightsSize, int *returnSize)
; 单调递减栈，从右向左处理。对第 i 个人，弹出所有比它矮的人（每个人
; 都能被看到），若栈非空还能看到第一个不矮于它的人。
;
; System V AMD64 ABI: rdi = heights, esi = heightsSize, rdx = returnSize

default rel

section .bss
vis_res: resd 100000
vis_stk: resd 100000

section .text
global canSeePersonsCount
canSeePersonsCount:
    mov     dword [rdx], esi        ; *returnSize = n
    lea     r9, [rel vis_res]
    lea     r10, [rel vis_stk]
    xor     r11d, r11d              ; 栈顶（元素个数）
    mov     ecx, esi
    dec     ecx                     ; i = n - 1
.loop:
    test    ecx, ecx
    js      .done
    xor     eax, eax                ; 可见人数
    mov     edx, dword [rdi + rcx*4]
.pop:
    test    r11d, r11d
    jz      .after_pop
    mov     esi, dword [r10 + r11*4 - 4]
    cmp     esi, edx
    jge     .after_pop
    dec     r11d
    inc     eax
    jmp     .pop
.after_pop:
    test    r11d, r11d
    jz      .store
    inc     eax
.store:
    mov     dword [r9 + rcx*4], eax
    mov     dword [r10 + r11*4], edx
    inc     r11d
    dec     ecx
    jmp     .loop
.done:
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
