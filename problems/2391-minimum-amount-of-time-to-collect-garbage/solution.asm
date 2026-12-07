; LeetCode 2391. Minimum Amount of Time to Collect Garbage
; int garbageCollection(char **garbage, int garbageSize, int *travel, int travelSize)
; 总时间 = 所有垃圾的收集时间（每个字符 1 分钟）
;        + 每种垃圾各自到达它最后出现位置的行驶时间。
; 一次扫描记录三种垃圾最后出现房屋之前的累计行驶时间，最后相加。
;
; System V AMD64 ABI: rdi = garbage, esi = garbageSize, rdx = travel,
;                     ecx = travelSize, 返回值 eax

default rel

section .text
global garbageCollection
garbageCollection:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r14, rdx                ; travel
    mov     r15d, ecx               ; travelSize
    xor     eax, eax                ; total garbage chars
    xor     r8d, r8d                ; travel time before current house
    xor     r9d, r9d                ; travel for last 'M'
    xor     r10d, r10d              ; travel for last 'P'
    xor     r11d, r11d              ; travel for last 'G'
    xor     r12d, r12d              ; house index
.house:
    cmp     r12d, esi
    jge     .done
    mov     r13, [rdi + r12*8]      ; garbage[i]
    xor     ecx, ecx
.chars:
    mov     bl, [r13 + rcx]
    test    bl, bl
    jz      .chars_done
    inc     eax
    cmp     bl, 'M'
    jne     .not_m
    mov     r9d, r8d
.not_m:
    cmp     bl, 'P'
    jne     .not_p
    mov     r10d, r8d
.not_p:
    cmp     bl, 'G'
    jne     .next_char
    mov     r11d, r8d
.next_char:
    inc     ecx
    jmp     .chars
.chars_done:
    cmp     r12d, r15d
    jge     .no_travel
    mov     ecx, [r14 + r12*4]
    add     r8d, ecx
.no_travel:
    inc     r12d
    jmp     .house
.done:
    add     eax, r9d
    add     eax, r10d
    add     eax, r11d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
