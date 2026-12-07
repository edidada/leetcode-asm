; LeetCode 3147. Taking Maximum Energy From the Mystic Dungeon
; int maximumEnergy(int *energy, int energySize, int k)
; 从后往前把相隔 k 的能量累加：energy[i] += energy[i+k]。
; 累加后每个位置就是从该位置出发能获得的总能量，取最大值。
;
; System V AMD64 ABI: rdi = energy, esi = energySize, edx = k

default rel

section .text
global maximumEnergy
maximumEnergy:
    mov     r8d, edx                ; k
    mov     eax, 0x80000000         ; best = INT_MIN
    mov     ecx, esi
    dec     ecx                     ; i = n - 1
.loop:
    cmp     ecx, 0
    jl      .done
    lea     edx, [rcx + r8]         ; i + k
    cmp     edx, esi
    jge     .no_add
    mov     r9d, dword [rdi + rdx*4]
    add     dword [rdi + rcx*4], r9d
.no_add:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r9d, eax
    jle     .next
    mov     eax, r9d
.next:
    dec     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
