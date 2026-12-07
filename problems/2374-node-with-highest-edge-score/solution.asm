; LeetCode 2374. Node With Highest Edge Score
; int edgeScore(int *edges, int edgesSize)
; edgeScore[i] 等于所有满足 edges[j] == i 的下标 j 之和。
; 直接用 64 位数组累加，再扫描找最大值；相等时保留更小的下标。
;
; System V AMD64 ABI: rdi = edges, esi = edgesSize, 返回值 eax

default rel

section .bss
align 8
es_score:
    resq 100000

section .text
global edgeScore
edgeScore:
    lea     r8, [rel es_score]
    mov     r9d, esi
    xor     ecx, ecx
.zero:
    cmp     ecx, r9d
    jge     .zero_done
    mov     qword [r8 + rcx*8], 0
    inc     ecx
    jmp     .zero
.zero_done:
    xor     ecx, ecx
.sum:
    cmp     ecx, esi
    jge     .find
    mov     eax, [rdi + rcx*4]      ; node = edges[i]
    add     qword [r8 + rax*8], rcx ; score[node] += i
    inc     ecx
    jmp     .sum
.find:
    xor     edx, edx                ; best index
    mov     r10, [r8]               ; best score
    mov     ecx, 1
.scan:
    cmp     ecx, esi
    jge     .done
    mov     rax, [r8 + rcx*8]
    cmp     rax, r10
    jle     .next
    mov     r10, rax
    mov     edx, ecx
.next:
    inc     ecx
    jmp     .scan
.done:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
