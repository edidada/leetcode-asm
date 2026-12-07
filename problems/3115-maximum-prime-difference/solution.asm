; LeetCode 3115. Maximum Prime Difference
; int maximumPrimeDifference(int *nums, int numsSize)
; 找到第一个和最后一个素数所在下标，二者之差即最大距离。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximumPrimeDifference
maximumPrimeDifference:
    xor     ecx, ecx                ; i = 0
    mov     r8d, -1                 ; first = -1
.find_first:
    cmp     ecx, esi
    jge     .first_done
    mov     eax, dword [rdi + rcx*4]
    call    prime_check
    test    eax, eax
    jnz     .got_first
    inc     ecx
    jmp     .find_first
.got_first:
    mov     r8d, ecx
.first_done:
    mov     r9d, r8d                ; last = first
    mov     ecx, esi
    dec     ecx                     ; i = numsSize - 1
.find_last:
    cmp     ecx, r8d
    jle     .done
    mov     eax, dword [rdi + rcx*4]
    call    prime_check
    test    eax, eax
    jnz     .got_last
    dec     ecx
    jmp     .find_last
.got_last:
    mov     r9d, ecx
.done:
    mov     eax, r9d
    sub     eax, r8d
    ret

; eax 输入一个整数，返回 eax = 1 表示素数、0 表示非素数。
; 破坏 edx、r10、r11。
prime_check:
    mov     r11d, eax               ; 保存 n
    cmp     eax, 2
    jl      .no
    je      .yes
    test    eax, 1
    jz      .no
    mov     r10d, 3                 ; 从 3 开始试除
.loop:
    mov     eax, r10d
    imul    eax, r10d
    cmp     eax, r11d               ; d*d > n ?
    jg      .yes
    mov     eax, r11d
    xor     edx, edx
    div     r10d
    test    edx, edx
    jz      .no
    add     r10d, 2
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
