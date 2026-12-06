; LeetCode 1653. Minimum Deletions to Make String Balanced
; int minimumDeletions(char *s)
; 从左到右扫描，维护左侧 'b' 的数量与右侧剩余 'a' 的数量。
; 对每个 'a'，删除它或删除它左边的所有 'b'，取较小代价。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global minimumDeletions
minimumDeletions:
    xor     r8d, r8d                ; 总 'a' 数量
    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .count_done
    cmp     eax, 'a'
    jne     .count_next
    inc     r8d
.count_next:
    inc     ecx
    jmp     .count

.count_done:
    mov     eax, r8d                ; best = 删除所有 'a'
    xor     edx, edx                ; 已扫描到的 'b' 数量
    xor     ecx, ecx

.scan:
    movzx   esi, byte [rdi + rcx]
    test    esi, esi
    je      .done
    cmp     esi, 'b'
    je      .is_b

    ; 当前是 'a'：删除它，右侧剩余 a 的数量减一
    dec     r8d
    mov     esi, edx
    add     esi, r8d                ; b_before + a_after
    cmp     esi, eax
    jge     .scan_next
    mov     eax, esi
    jmp     .scan_next

.is_b:
    inc     edx

.scan_next:
    inc     ecx
    jmp     .scan

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
