; LeetCode 1745. Palindrome Partitioning IV
; bool checkPartitioning(char *s)
; 预处理所有子串是否回文，再枚举两个切分点，判断三段是否都为回文。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
pp_table:
    resb 2000 * 2000
pp_suffix:
    resb 2000

section .text
global checkPartitioning
checkPartitioning:
    push    r12
    mov     r12, rdi                ; s

    ; 求长度
    xor     r8d, r8d
.len_loop:
    cmp     byte [r12 + r8], 0
    je      .len_done
    inc     r8d
    jmp     .len_loop
.len_done:
    cmp     r8d, 3
    jl      .false

    lea     r9, [rel pp_table]
    lea     r10, [rel pp_suffix]

    ; DP：table[i][j] 表示 s[i..j] 是否回文
    mov     ecx, r8d
    dec     ecx                     ; i = n-1
.outer:
    test    ecx, ecx
    js      .suffix
    mov     edx, ecx                ; j = i
.inner:
    cmp     edx, r8d
    jge     .next_i

    movzx   eax, byte [r12 + rcx]
    movzx   r11d, byte [r12 + rdx]
    cmp     eax, r11d
    jne     .store0

    mov     eax, edx
    sub     eax, ecx
    cmp     eax, 2
    jl      .store1

    lea     eax, [rcx + 1]
    imul    eax, r8d
    add     eax, edx
    dec     eax
    cmp     byte [r9 + rax], 0
    je      .store0

.store1:
    mov     eax, ecx
    imul    eax, r8d
    add     eax, edx
    mov     byte [r9 + rax], 1
    jmp     .cont

.store0:
    mov     eax, ecx
    imul    eax, r8d
    add     eax, edx
    mov     byte [r9 + rax], 0
.cont:
    inc     edx
    jmp     .inner

.next_i:
    dec     ecx
    jmp     .outer

    ; suffix[j] = table[j][n-1]
.suffix:
    xor     ecx, ecx
.suffix_loop:
    cmp     ecx, r8d
    jge     .check
    mov     eax, ecx
    imul    eax, r8d
    add     eax, r8d
    dec     eax
    movzx   edx, byte [r9 + rax]
    mov     [r10 + rcx], dl
    inc     ecx
    jmp     .suffix_loop

    ; 枚举第一段结尾 i（1..n-2）与第二段结尾 j（i+1..n-1）
.check:
    mov     ecx, 1
.check_i:
    mov     eax, r8d
    sub     eax, 2
    cmp     ecx, eax
    jg      .false

    mov     eax, ecx
    dec     eax
    cmp     byte [r9 + rax], 0       ; table[0][i-1]
    je      .next_i2

    lea     edx, [rcx + 1]
.check_j:
    cmp     edx, r8d
    jge     .next_i2

    mov     eax, ecx
    imul    eax, r8d
    add     eax, edx
    dec     eax
    cmp     byte [r9 + rax], 0       ; table[i][j-1]
    je      .next_j

    cmp     byte [r10 + rdx], 0      ; table[j][n-1]
    jne     .true

.next_j:
    inc     edx
    jmp     .check_j

.next_i2:
    inc     ecx
    jmp     .check_i

.true:
    mov     eax, 1
    pop     r12
    ret
.false:
    xor     eax, eax
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
