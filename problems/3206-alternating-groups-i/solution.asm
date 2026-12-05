; LeetCode 3206. Alternating Groups I
; int numberOfAlternatingGroups(int *colors, int colorsSize)
; 在环形数组上枚举每个长度为 3 的窗口，统计颜色交替的窗口数。
;
; System V AMD64 ABI: rdi = colors, esi = colorsSize, 返回值 eax

default rel

section .text
global numberOfAlternatingGroups
numberOfAlternatingGroups:
    xor     eax, eax                    ; count = 0
    xor     ecx, ecx                    ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done

    lea     edx, [rcx + 1]              ; i + 1
    cmp     edx, esi
    jl      .have_next
    xor     edx, edx                    ; wrap to 0
.have_next:
    lea     r8d, [rcx + 2]              ; i + 2
    cmp     r8d, esi
    jl      .have_next2
    sub     r8d, esi                    ; wrap
.have_next2:
    mov     r9d, dword [rdi + rcx*4]    ; colors[i]
    mov     r10d, dword [rdi + rdx*4]   ; colors[i + 1]
    cmp     r9d, r10d
    je      .skip
    mov     r11d, dword [rdi + r8*4]    ; colors[i + 2]
    cmp     r10d, r11d
    je      .skip
    inc     eax

.skip:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
