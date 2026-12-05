; LeetCode 744. Find Smallest Letter Greater Than Target
; char nextGreatestLetter(char *letters, int lettersSize, char target)
; 二分查找第一个严格大于 target 的字符，找不到则回绕到 letters[0]。
;
; System V AMD64 ABI: rdi = letters, esi = size, dl = target, 返回值 al

default rel

section .text
global nextGreatestLetter
nextGreatestLetter:
    xor     eax, eax                ; lo
    mov     ecx, esi                ; hi (exclusive)

.loop:
    cmp     eax, ecx
    jge     .wrap
    lea     r8d, [rax + rcx]
    shr     r8d, 1
    mov     r9b, byte [rdi + r8]
    cmp     r9b, dl
    jbe     .go_right
    mov     ecx, r8d
    jmp     .loop

.go_right:
    lea     eax, [r8 + 1]
    jmp     .loop

.wrap:
    cmp     eax, esi
    jl      .found
    xor     eax, eax

.found:
    movzx   eax, byte [rdi + rax]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
