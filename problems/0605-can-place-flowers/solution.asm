; LeetCode 605. Can Place Flowers
; bool canPlaceFlowers(int *flowerbed, int flowerbedSize, int n)
; 贪心：只要当前位置和左右相邻位置都为空，就种花。
;
; System V AMD64 ABI: rdi = flowerbed, esi = size, edx = n

default rel

section .text
global canPlaceFlowers
canPlaceFlowers:
    mov     eax, edx                ; remaining flowers
    test    eax, eax
    jle     .true
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    cmp     dword [rdi + rcx*4], 0
    jne     .next

    test    ecx, ecx
    jz      .check_right
    mov     r8d, dword [rdi + rcx*4 - 4]
    test    r8d, r8d
    jnz     .next

.check_right:
    lea     r9d, [rcx + 1]
    cmp     r9d, esi
    jge     .plant
    mov     r8d, dword [rdi + rcx*4 + 4]
    test    r8d, r8d
    jnz     .next

.plant:
    mov     dword [rdi + rcx*4], 1
    dec     eax
    jle     .true

.next:
    inc     ecx
    jmp     .loop

.done:
    test    eax, eax
    setle   al
    movzx   eax, al
    ret

.true:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
