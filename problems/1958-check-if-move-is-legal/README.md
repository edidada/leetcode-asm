# 1958. Check if Move is Legal

[LeetCode](https://leetcode.com/problems/check-if-move-is-legal/)

## 思路

落子点必须是空格（题目保证），检查 8 个方向：

1. 沿方向走一步，若越界或是空格、或与落子同色，则该方向不成立；
2. 相邻格必须是对方颜色，继续沿该方向前进；
3. 遇到空格则该方向失败；遇到己方颜色则说明形成了合法的夹击，返回 `true`。

任一方向成立即返回 `true`。

## 复杂度

- 时间：O(1)（最多 8 个方向，每方向最多 8 格）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
