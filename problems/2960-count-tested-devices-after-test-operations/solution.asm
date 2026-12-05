; LeetCode 2960. Count Tested Devices After Test Operations
; int countTestedDevices(int *batteryPercentages, int batteryPercentagesSize)
; 维护一个累计扣减量 dec。第 i 个设备实际电量为 battery[i] - dec，
; 若大于 0 则测试次数加一，并把 dec 加一（后续所有设备再减 1）。
;
; System V AMD64 ABI: rdi = batteryPercentages, esi = size

default rel

section .text
global countTestedDevices
countTestedDevices:
    xor     eax, eax                ; tested
    xor     ecx, ecx                ; index
    xor     r8d, r8d                ; 累计扣减量

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    sub     edx, r8d
    cmp     edx, 0
    jle     .next
    inc     eax
    inc     r8d
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
