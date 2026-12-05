; LeetCode 234. Palindrome Linked List
; bool isPalindromeList(struct ListNode *head)
; 把链表值复制到静态数组，再用双指针判断回文。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .bss
align 4
palindrome_list_values:
    resd 100000

section .text
global isPalindromeList
isPalindromeList:
    lea     r8, [rel palindrome_list_values]
    xor     ecx, ecx

.copy:
    test    rdi, rdi
    jz      .check
    mov     eax, dword [rdi]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    mov     rdi, qword [rdi + 8]
    jmp     .copy

.check:
    xor     edx, edx
    lea     r9d, [rcx - 1]

.compare:
    cmp     edx, r9d
    jge     .true
    mov     eax, dword [r8 + rdx*4]
    cmp     eax, dword [r8 + r9*4]
    jne     .false
    inc     edx
    dec     r9d
    jmp     .compare

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
