# 2739. Total Distance Traveled（GAS 版）

[LeetCode](https://leetcode.com/problems/total-distance-traveled/)

## 思路

每行驶 5 升油的路程，就可以从备用油箱取 1 升，等价于剩余油量净减少 4 升、总消耗量增加 1 升。循环模拟直到剩余油量不足 5 升或备用油用完，最后总升数乘以 10 即为公里数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mainTank)
- 空间：O(1)

