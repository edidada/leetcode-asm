; LeetCode 2358. Maximum Number of Groups Entering a Competition
; int maximumGroups(int *grades, int gradesSize)
; 排序后按 1, 2, 3, ... 的人数分组即可同时满足人数严格递增、
; 总分严格递增（组内元素都大于前一组）。因此答案就是最大的 k，
; 使 1 + 2 + ... + k <= n。grades 本身不需要使用。
;
; System V AMD64 ABI: rdi = grades, esi = gradesSize, 返回值 eax

default rel

section .text
global maximumGroups
maximumGroups:
    xor     eax, eax                ; groups
    xor     ecx, ecx                ; used students
.loop:
    lea     edx, [rax + 1]          ; size of the next group
    add     ecx, edx
    cmp     ecx, esi
    jg      .done
    inc     eax
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
