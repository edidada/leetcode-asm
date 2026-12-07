; LeetCode 2405. Optimal Partition of String
; int partitionString(char *s)
; 贪心切分：用 26 位掩码记录当前子串字符，遇到重复字符就新开一段。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global partitionString
partitionString:
    xor     eax, eax
    cmp     byte [rdi], 0
    je      .ret

    mov     eax, 1                  ; 至少一段
    xor     edx, edx                ; 当前段的字符掩码
.loop:
    movzx   ecx, byte [rdi]
    test    cl, cl
    jz      .ret
    sub     ecx, 'a'
    bt      edx, ecx
    jc      .duplicate
    bts     edx, ecx
    jmp     .next
.duplicate:
    inc     eax                     ; 开启新的一段
    xor     edx, edx
    bts     edx, ecx
.next:
    inc     rdi
    jmp     .loop
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
