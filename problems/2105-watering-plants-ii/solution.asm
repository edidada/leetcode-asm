; LeetCode 2105. Watering Plants II
; int minimumRefill(int *plants, int plantsSize, int capacityA, int capacityB)
; 双指针模拟：A 从左往右、B 从右往左；相遇时只有剩余水更多的一方能浇水。
;
; System V AMD64 ABI: rdi = plants, esi = plantsSize
;                     edx = capacityA, ecx = capacityB

default rel

section .text
global minimumRefill
minimumRefill:
    xor     eax, eax                ; refills
    mov     r8d, edx                ; canA
    mov     r9d, ecx                ; canB
    xor     r10d, r10d              ; i
    mov     r11d, esi
    dec     r11d                    ; j

.loop:
    cmp     r10d, r11d
    jge     .middle
    ; A 浇水
    cmp     r8d, dword [rdi + r10*4]
    jge     .a_water
    inc     eax
    mov     r8d, edx
.a_water:
    sub     r8d, dword [rdi + r10*4]
    inc     r10d
    ; B 浇水
    cmp     r9d, dword [rdi + r11*4]
    jge     .b_water
    inc     eax
    mov     r9d, ecx
.b_water:
    sub     r9d, dword [rdi + r11*4]
    dec     r11d
    jmp     .loop

.middle:
    jne     .done                   ; i > j，没有中间植物
    ; i == j：由剩余水量较多的人来浇
    mov     edx, r8d
    cmp     edx, r9d
    cmovl   edx, r9d
    cmp     edx, dword [rdi + r10*4]
    jge     .done
    inc     eax
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
