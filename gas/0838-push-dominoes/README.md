# 838. Push Dominoes（GAS 版）

[LeetCode](https://leetcode.com/problems/push-dominoes/)

## 思路

两次扫描：从左往右记录“向右的推力”`R[i]`（遇到 `R` 置为 n，遇到 `L` 清零，否则递减）；再从右往左记录“向左的推力”`L[i]`。比较两者大小即可决定每格最终倒向。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

