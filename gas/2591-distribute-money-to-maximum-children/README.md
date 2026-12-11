# 2591. Distribute Money to Maximum Children（GAS 版）

[LeetCode](https://leetcode.com/problems/distribute-money-to-maximum-children/)

## 思路

先保证每个孩子至少得到 1 美元，剩余的钱每 7 美元可以让一个孩子达到 8 美元。
贪心地计算完整 8 美元的人数，再处理两个边界：

- 钱多到所有人都能拿 8 却还有剩余，必须让一个孩子拿更多，人数减一。
- 最后只剩一个孩子且他会拿到 4 美元，这违反规则，人数再减一。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

