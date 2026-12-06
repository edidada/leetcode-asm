; LeetCode 2079. Watering Plants
; int wateringPlants(int *plants, int plantsSize, int capacity)
; 模拟：水量不足时回到河边装满，再走回当前植物，代价为 2*i。
;
; System V AMD64 ABI: rdi = plants, esi = plantsSize, edx = capacity

default rel

section .text
global wateringPlants
wateringPlants:
    xor     eax, eax                ; steps
    mov     r8d, edx                ; water left
    xor     ecx, ecx                ; i
    test    esi, esi
    jle     .done

.loop:
    cmp     r8d, dword [rdi + rcx*4]
    jge     .water
    lea     r9d, [rcx + rcx]        ; 2 * i
    add     eax, r9d                ; walk back and forth
    mov     r8d, edx                ; refill
.water:
    sub     r8d, dword [rdi + rcx*4]
    inc     eax                     ; step to the next plant
    inc     ecx
    cmp     ecx, esi
    jl      .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
