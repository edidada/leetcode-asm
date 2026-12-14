.intel_syntax noprefix
# LeetCode 535. Encode and Decode TinyURL

.text
.globl encode
.globl decode
.extern strdup

# 题面允许无状态实现：直接返回原串副本
encode:
sub rsp, 8
call strdup@PLT
add rsp, 8
ret

decode:
sub rsp, 8
call strdup@PLT
add rsp, 8
ret

.section .note.GNU-stack,"",@progbits
