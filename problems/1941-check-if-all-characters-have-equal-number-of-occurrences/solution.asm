; LeetCode 1941. Check if All Characters Have Equal Number of Occurrences
; bool areOccurrencesEqual(char *s)
; 统计 26 个字母的出现次数，所有非零次数必须相等。
;
; System V AMD64 ABI: rdi = s, 返回值 eax (0/1)

default rel

section .text
global areOccurrencesEqual
areOccurrencesEqual:
    sub     rsp, 128
    mov     r9, rdi                 ; s
    mov     r8, rsp                 ; counts[26]（每个 4 字节）
    xor     eax, eax
    mov     ecx, 32
    mov     rdi, r8
    rep stosd                       ; 清零 128 字节

.count:
    movzx   eax, byte [r9]
    test    al, al
    jz      .check
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     r9
    jmp     .count

.check:
    xor     ecx, ecx
    xor     edx, edx                ; 基准次数
.cloop:
    cmp     ecx, 26
    jge     .yes
    mov     eax, dword [r8 + rcx*4]
    test    eax, eax
    jz      .next
    test    edx, edx
    jnz     .compare
    mov     edx, eax                ; 记录第一个非零次数
    jmp     .next
.compare:
    cmp     eax, edx
    jne     .no
.next:
    inc     ecx
    jmp     .cloop

.yes:
    mov     eax, 1
    add     rsp, 128
    ret
.no:
    xor     eax, eax
    add     rsp, 128
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
