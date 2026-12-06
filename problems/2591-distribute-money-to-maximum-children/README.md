# 2591. Distribute Money to Maximum Children

[LeetCode](https://leetcode.com/problems/distribute-money-to-maximum-children/)

## 思路

先保证每个孩子至少得到 1 美元，剩余的钱每 7 美元可以让一个孩子达到 8 美元。
贪心地计算完整 8 美元的人数，再处理两个边界：

- 钱多到所有人都能拿 8 却还有剩余，必须让一个孩子拿更多，人数减一。
- 最后只剩一个孩子且他会拿到 4 美元，这违反规则，人数再减一。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
