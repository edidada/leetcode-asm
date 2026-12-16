# 刷题进度

用纯 NASM（x86-64 / System V ABI）实现 LeetCode 题目：每个题目录含 `solution.asm`、`test.c`、`README.md`，由 `scripts/test_local.sh` 与 GitHub Actions 全量编译运行。

## 总览

- 已完成：**2369 道**
- 题号范围：1 - 4137
- 最近更新：2026-12-16
- 最近一次批量新增：6 道（0146 / 0295 / 0341 / 0380 / 1016 / 1286，NASM 与 GAS 同批同步；批 31 共 29 题全部落地）
- 再上一批：17 道（0173 / 0208 / 0225 / 0297 / 0304 / 0382 / 0384 / 0398 / 0528 / 0622 / 0641 / 0703 / 0705 / 0706 / 0707 / 0900 / 0901，NASM 与 GAS 同批同步）
- 再上一批：29 道（0273 / 0282 / 0301 / 0315 / 0321 / 0327 / 0332 / 0363 / 0373 / 0399 / 0407 / 0420 / 0466 / 0472 / 0479 / 0480 / 0493 / 0502 / 0514 / 0546 / 0552 / 0564 / 0638 / 0652 / 0655 / 0659 / 0690 / 0692 / 0698，NASM 与 GAS 同批同步）
- 上一次批量新增：29 道（0609 / 0636 / 0649 / 0658 / 0667 / 0670 / 0672 / 0678 / 0684 / 0686 / 0688 / 0808 / 0811 / 0813 / 0816 / 0833 / 0837 / 0880 / 0889 / 0898 / 0952 / 0954 / 0955 / 0959 / 0963 / 0966 / 0968 / 0971 / 0972，NASM 与 GAS 同批同步）
- 上一次批量新增：5 道（0592 / 0624 / 0640 / 0648 / 0654，NASM 与 GAS 同批同步）
- 上一次批量新增：8 道（0589 / 0590 / 0653 / 0661 / 1758 / 1886 / 2644 / 3033，NASM 与 GAS 同批同步）
- 上一次批量新增：11 道（0131 / 0306 / 0395 / 0473 / 0483 / 0517 / 0529 / 0554 / 0593 / 0623 / 0637，NASM 与 GAS 同批同步）
- 上一次批量新增：6 道（0433 / 0437 / 0438 / 0445 / 0450 / 0464，NASM 与 GAS 同批同步）
- 上一次批量新增：29 道（0720/0743/0786/0795/0798/0839/0862/0863/0865/0871/0878/0879/0887/0891/0902/0903/0909/0920/0924/0928/0936/0940/0947，及 0739/0820/0823/0835/0853/0866）
- 上一次批量新增：18 道（0278 / 0374 / 0375 / 0388 / 0401 / 0413 / 0423 / 0435 / 0451 / 0456 / 0481 / 0523 / 0525 / 0537 / 0553 / 0565 / 0567 / 0611，NASM 与 GAS 同批同步）；上一批 29 道起于 0462 / 0463 / 0467 / 0468 / 0474 / 0475 / 0477 / 0485 / 0486 / 0492 / 0495 / 0496 / 0498 / 0503 / 0504 / 0507 / 0509 / 0513 / 0515 / 0520 / 0521 / 0530 / 0538 / 0541 / 0543 / 0551 / 0557 / 0561 / 0563）

## 批次记录

| 日期 | 新增 | 累计 | 说明 |
|---|---|---|---|
| 2026-12-13 | 29 | 2311 | 0273–0698 区间免费题 29 道（NASM 与 GAS 同步） |
| 2026-12-14 | 22 | 2333 | 0427/0470/0535/0558/0629/0630/0639/0664/0668/0679/0685/0689/0719/0722/0730/0741/0782/0827/0842/0906/0956/0960 批量推进中（NASM 与 GAS 同步） |
| 2026-12-14 | 4 | 2337 | 0133/0632/0815/0975（批 30 收尾，NASM 与 GAS 同步） |
| 2026-12-14 | 3 | 2340 | 0721/0857/0894（批 30 完成，29 题全部落地） |
| 2026-12-14 | 6 | 2346 | 0138/0155/0232/1008/1019/1038（批 31 起步，免费题 29 题的 6 道） |
| 2026-12-16 | 17 | 2363 | 0173/0208/0225/0297/0304/0382/0384/0398/0528/0622/0641/0703/0705/0706/0707/0900/0901（批 31 续，NASM 与 GAS 同步） |
| 2026-12-16 | 6 | 2369 | 0146/0295/0341/0380/1016/1286（批 31 收尾，29 题全部落地） |
| 2026-12-13 | 29 | 2282 | 0609–0972 区间免费题 29 道（NASM 与 GAS 同步） |
| 2026-12-13 | 5 | 2253 | 0592/0624/0640/0648/0654（NASM 与 GAS 同步） |
| 2026-12-13 | 8 | 2248 | 0589/0590/0653/0661/1758/1886/2644/3033（NASM 与 GAS 同步） |
| 2026-12-13 | 6 | 2240 | 0236/0275/0391/0417/0429/0440（NASM 与 GAS 同步） |
| 2026-12-13 | 11 | 2234 | 0131/0306/0395/0473/0483/0517/0529/0554/0593/0623/0637（NASM 与 GAS 同步） |
| 2026-12-13 | 6 | 2223 | 0433–0464 区间免费题 6 道（NASM 与 GAS 同步） |
| 2026-12-13 | 29 | 2217 | 0720–0947 缺口 29 题（NASM 与 GAS 同步） |
| 2026-12-13 | 29 | 2188 | 0148–0700 区间免费题 29 道（NASM 与 GAS 同步） |
| 2026-12-13 | 18 | 2159 | 0278–0611 区间免费题 18 道（含前批 11 题，本轮共 29 道；NASM 与 GAS 同步） |
| 2026-12-13 | 27 | 2079 | 0701–0998 缺口 27 题（另有 0764 / 0765 改写为双分支同实现） |
| 2026-12-13 | 27 | 2106 | 0127–0461 缺口 27 题（NASM 与 GAS 同批同步，含 0453/0461 重写） |
| 2026-12-13 | 15 | 2121 | 0462–0563 区间 15 题新增（同区间另 14 题按统一结构重写） |
| 2026-12-13 | 14 | 2135 | 0487–0566 缺口 14 题（NASM 与 GAS 同批同步） |
| 2026-12-13 | 8 | 2052 | 早期遗留缺口 0224 / 0228 / 0257 / 0289 / 0299 / 0412 / 0500 / 0506（NASM 与 GAS 同步） |
| 2026-12-12 | 9 | 2044 | 早期遗留缺口 0149 / 0164 / 0165 / 0166 / 0179 / 0199 / 0216 / 0220 / 0227（NASM 与 GAS 同步） |
| 2026-12-12 | 14 | 2035 | 早期遗留缺口 0124 / 0128 / 0129 / 0130 / 0132 / 0134 / 0135 / 0142 / 0143 / 0147 / 0151 / 0152 / 0153 / 0154（NASM 与 GAS 同步） |
| 2026-12-12 | 1 | 2021 | 早期遗留缺口 0095（NASM 与 GAS 同步） |
| 2026-12-12 | 2 | 2020 | 早期遗留缺口 0116 / 0117（NASM 与 GAS 同步） |
| 2026-12-12 | 5 | 2018 | 早期遗留缺口 0105 / 0106 / 0109 / 0114 / 0115（NASM 与 GAS 同步） |
| 2026-12-12 | 8 | 2013 | 早期遗留缺口 0090 / 0093 / 0099 / 0102 / 0103 / 0107 / 0113 / 0118（NASM 与 GAS 同步） |
| 2026-12-12 | 5 | 2005 | 早期遗留缺口 0049 / 0051 / 0068 / 0076 / 0085（NASM 与 GAS 同步） |
| 2026-12-12 | 5 | 2000 | 早期遗留缺口 0040 / 0043 / 0044 / 0065 / 0087（NASM 与 GAS 同步） |
| 2026-12-12 | 5 | 1995 | 早期遗留缺口 0052 / 0057 / 0060 / 0071 / 0079（NASM 与 GAS 同步） |
| 2026-12-12 | 5 | 1990 | 早期遗留缺口 0047 / 0061 / 0077 / 0078 / 0082（NASM 与 GAS 同步） |
| 2026-12-12 | 9 | 1985 | 早期遗留缺口 0015 / 0017 / 0018 / 0023 / 0024 / 0025 / 0030 / 0037 / 0039（NASM 与 GAS 同步） |
| 2026-12-12 | 7 | 1976 | 早期遗留缺口 0004 / 0005 / 0010 / 0022 / 0032 / 0046 / 0048（NASM 与 GAS 同步） |
| 2026-12-12 | 10 | 1969 | 早期遗留缺口 0003 / 0006 / 0008 / 0012 / 0016 / 0029 / 0031 / 0036 / 0038 / 0045（NASM 与 GAS 同步） |
| 2026-12-12 | 3 | 1959 | 4132 / 4133 / 4137（4136 之后仅剩的三道免费题，NASM 与 GAS 同步） |
| 2026-12-12 | 8 | 1956 | 按题号升序（4126 - 4136 区间中的免费题，跳过付费 4129/4138、暂缓 4132/4133/4137；NASM 与 GAS 同步） |
| 2026-12-12 | 29 | 1934 | 按题号升序（3111 - 3714 区间中的免费题，跳过 SQL/pandas/设计类题目） |
| 2026-12-11 | 29 | 1876 | 按题号升序（2449 - 2856 区间中的免费题，跳过设计类/树类/返回数组类题目） |
| 2026-12-11 | 29 | 1847 | 按题号升序（2101 - 2447 区间中的免费题，跳过 2132 二维前缀和难题与设计类题目） |
| 2026-12-11 | 29 | 1818 | 按题号升序（1616 - 2099 区间中的免费题，跳过设计类/交互类；1616-1654 的 11 道先行提交，本批补齐 29 道） |
| 2026-12-11 | 12 | 1789 | 按题号升序补充（1556 - 1608 区间中尚未实现的 12 道免费题；该区间其余题目此前已完成或为付费/设计类） |
| 2026-12-11 | 29 | 1777 | 按题号升序（1424 - 1552，跳过 1420 数位 DP、1434/1444/1467/1478/1494 等极难题与 1476 设计类题目） |
| 2026-12-11 | 29 | 1748 | 按题号升序（1335 - 1419，跳过 1335 前的空缺、1348/1352/1357 等设计类题目以及过难的 1397） |
| 2026-12-11 | 29 | 1719 | 按题号升序（1277 - 1334，跳过 1279/1281/1282/1286/1290/1293 等付费与设计类题目） |
| 2026-12-10 | 29 | 1690 | 按题号升序（1209 - 1276，跳过 1264/1265/1266 等付费与设计类题目） |
| 2026-12-10 | 29 | 1661 | 按题号升序（1095 - 1203，跳过 1096/1146/1157/1172/1178 设计类与交互题） |
| 2026-12-10 | 29 | 1633 | 按题号升序（1029 - 1094，跳过 1037/1038 付费题） |
| 2026-12-10 | 29 | 1604 | 按题号升序（981 - 1027） |
| 2026-12-10 | 29 | 1575 | 按题号升序（915 - 980） |
| 2026-12-10 | 29 | 1547 | 按题号升序（840 - 914） |
| 2026-12-10 | 8 | 1518 | 按题号升序（809 - 838） |
| 2026-12-10 | 19 | 1510 | 按题号升序（773 - 807） |
| 2026-12-10 | 14 | 1491 | 按题号升序（748 - 769） |
| 2026-12-10 | 10 | 1477 | 免费简单题（999 - 3979） |
| 2026-12-10 | 10 | 1467 | 免费简单题（819 - 2545） |
| 2026-12-10 | 10 | 1457 | 免费简单题（1078 - 4125） |
| 2026-12-10 | 10 | 1447 | 免费简单题（832 - 4052） |
| 2026-12-10 | 10 | 1437 | 免费简单题（989 - 4074） |
| 2026-12-09 | 10 | 1427 | 免费简单题（1200 - 4083） |
| 2026-12-09 | 9 | 1417 | 4070 - 4097 与旧号空缺 |
| 2026-12-09 | 14 | 1408 | 补齐旧号空缺（824 - 1282） |
| 2026-12-09 | 51 | 1394 | 3823 - 4092 |
| 2026-12-09 | 19 | 1362 | 3823 - 3890 |
| 2026-12-09 | 40 | 1343 | 3652 - 3819 |

## 本批新增题目（8）

| 题号 | 标题 | 目录 |
|---|---|---|
| 224 | Basic Calculator | `0224-basic-calculator` |
| 228 | Summary Ranges | `0228-summary-ranges` |
| 257 | Binary Tree Paths | `0257-binary-tree-paths` |
| 289 | Game of Life | `0289-game-of-life` |
| 299 | Bulls and Cows | `0299-bulls-and-cows` |
| 412 | Fizz Buzz | `0412-fizz-buzz` |
| 500 | Keyboard Row | `0500-keyboard-row` |
| 506 | Relative Ranks | `0506-relative-ranks` |

## 上一批新增题目（9）

| 题号 | 标题 | 目录 |
|---|---|---|
| 149 | Max Points on a Line | `0149-max-points-on-a-line` |
| 164 | Maximum Gap | `0164-maximum-gap` |
| 165 | Compare Version Numbers | `0165-compare-version-numbers` |
| 166 | Fraction to Recurring Decimal | `0166-fraction-to-recurring-decimal` |
| 179 | Largest Number | `0179-largest-number` |
| 199 | Binary Tree Right Side View | `0199-binary-tree-right-side-view` |
| 216 | Combination Sum III | `0216-combination-sum-iii` |
| 220 | Contains Duplicate III | `0220-contains-duplicate-iii` |
| 227 | Basic Calculator II | `0227-basic-calculator-ii` |

## 上一批新增题目（14）

| 题号 | 标题 | 目录 |
|---|---|---|
| 124 | Binary Tree Maximum Path Sum | `0124-binary-tree-maximum-path-sum` |
| 128 | Longest Consecutive Sequence | `0128-longest-consecutive-sequence` |
| 129 | Sum Root to Leaf Numbers | `0129-sum-root-to-leaf-numbers` |
| 130 | Surrounded Regions | `0130-surrounded-regions` |
| 132 | Palindrome Partitioning II | `0132-palindrome-partitioning-ii` |
| 134 | Gas Station | `0134-gas-station` |
| 135 | Candy | `0135-candy` |
| 142 | Linked List Cycle II | `0142-linked-list-cycle-ii` |
| 143 | Reorder List | `0143-reorder-list` |
| 147 | Insertion Sort List | `0147-insertion-sort-list` |
| 151 | Reverse Words in a String | `0151-reverse-words-in-a-string` |
| 152 | Maximum Product Subarray | `0152-maximum-product-subarray` |
| 153 | Find Minimum in Rotated Sorted Array | `0153-find-minimum-in-rotated-sorted-array` |
| 154 | Find Minimum in Rotated Sorted Array II | `0154-find-minimum-in-rotated-sorted-array-ii` |

## 更早一批新增题目（1）

## 上一批新增题目（2）

| 题号 | 标题 | 目录 |
|---|---|---|
| 116 | Populating Next Right Pointers in Each Node | `0116-populating-next-right-pointers-in-each-node` |
| 117 | Populating Next Right Pointers in Each Node II | `0117-populating-next-right-pointers-in-each-node-ii` |

## 上一批新增题目（5）
| 题号 | 标题 | 目录 |
|---|---|---|
| 105 | Construct Binary Tree from Preorder and Inorder Traversal | `0105-construct-binary-tree-from-preorder-and-inorder-traversal` |
| 106 | Construct Binary Tree from Inorder and Postorder Traversal | `0106-construct-binary-tree-from-inorder-and-postorder-traversal` |
| 109 | Convert Sorted List to Binary Search Tree | `0109-convert-sorted-list-to-binary-search-tree` |
| 114 | Flatten Binary Tree to Linked List | `0114-flatten-binary-tree-to-linked-list` |
| 115 | Distinct Subsequences | `0115-distinct-subsequences` |

## 上一批新增题目（8）

| 题号 | 标题 | 目录 |
|---|---|---|
| 90 | Subsets II | `0090-subsets-ii` |
| 93 | Restore IP Addresses | `0093-restore-ip-addresses` |
| 99 | Recover Binary Search Tree | `0099-recover-binary-search-tree` |
| 102 | Binary Tree Level Order Traversal | `0102-binary-tree-level-order-traversal` |
| 103 | Binary Tree Zigzag Level Order Traversal | `0103-binary-tree-zigzag-level-order-traversal` |
| 107 | Binary Tree Level Order Traversal II | `0107-binary-tree-level-order-traversal-ii` |
| 113 | Path Sum II | `0113-path-sum-ii` |
| 118 | Pascal's Triangle | `0118-pascals-triangle` |

## 上一批新增题目（5）
| 题号 | 标题 | 目录 |
|---|---|---|
| 49 | Group Anagrams | `0049-group-anagrams` |
| 51 | N-Queens | `0051-n-queens` |
| 68 | Text Justification | `0068-text-justification` |
| 76 | Minimum Window Substring | `0076-minimum-window-substring` |
| 85 | Maximal Rectangle | `0085-maximal-rectangle` |

## 上一批新增题目（5）

| 题号 | 标题 | 目录 |
|---|---|---|
| 40 | Combination Sum II | `0040-combination-sum-ii` |
| 43 | Multiply Strings | `0043-multiply-strings` |
| 44 | Wildcard Matching | `0044-wildcard-matching` |
| 65 | Valid Number | `0065-valid-number` |
| 87 | Scramble String | `0087-scramble-string` |

## 上一批新增题目（5）

| 题号 | 标题 | 目录 |
|---|---|---|
| 52 | N-Queens II | `0052-n-queens-ii` |
| 57 | Insert Interval | `0057-insert-interval` |
| 60 | Permutation Sequence | `0060-permutation-sequence` |
| 71 | Simplify Path | `0071-simplify-path` |
| 79 | Word Search | `0079-word-search` |

## 上一批新增题目（5）


| 题号 | 标题 | 目录 |
|---|---|---|
| 47 | Permutations II | `0047-permutations-ii` |
| 61 | Rotate List | `0061-rotate-list` |
| 77 | Combinations | `0077-combinations` |
| 78 | Subsets | `0078-subsets` |
| 82 | Remove Duplicates from Sorted List II | `0082-remove-duplicates-from-sorted-list-ii` |

## 上一批新增题目（9）


| 题号 | 标题 | 目录 |
|---|---|---|
| 15 | 3Sum | `0015-3sum` |
| 17 | Letter Combinations of a Phone Number | `0017-letter-combinations-of-a-phone-number` |
| 18 | 4Sum | `0018-4sum` |
| 23 | Merge k Sorted Lists | `0023-merge-k-sorted-lists` |
| 24 | Swap Nodes in Pairs | `0024-swap-nodes-in-pairs` |
| 25 | Reverse Nodes in k-Group | `0025-reverse-nodes-in-k-group` |
| 30 | Substring with Concatenation of All Words | `0030-substring-with-concatenation-of-all-words` |
| 37 | Sudoku Solver | `0037-sudoku-solver` |
| 39 | Combination Sum | `0039-combination-sum` |

## 上一批新增题目（7）

| 题号 | 标题 | 目录 |
|---|---|---|
| 4 | Median of Two Sorted Arrays | `0004-median-of-two-sorted-arrays` |
| 5 | Longest Palindromic Substring | `0005-longest-palindromic-substring` |
| 10 | Regular Expression Matching | `0010-regular-expression-matching` |
| 22 | Generate Parentheses | `0022-generate-parentheses` |
| 32 | Longest Valid Parentheses | `0032-longest-valid-parentheses` |
| 46 | Permutations | `0046-permutations` |
| 48 | Rotate Image | `0048-rotate-image` |

## 上一批新增题目（10）

| 题号 | 标题 | 目录 |
|---|---|---|
| 3 | Longest Substring Without Repeating Characters | `0003-longest-substring-without-repeating-characters` |
| 6 | Zigzag Conversion | `0006-zigzag-conversion` |
| 8 | String to Integer (atoi) | `0008-string-to-integer-atoi` |
| 12 | Integer to Roman | `0012-integer-to-roman` |
| 16 | 3Sum Closest | `0016-3sum-closest` |
| 29 | Divide Two Integers | `0029-divide-two-integers` |
| 31 | Next Permutation | `0031-next-permutation` |
| 36 | Valid Sudoku | `0036-valid-sudoku` |
| 38 | Count and Say | `0038-count-and-say` |
| 45 | Jump Game II | `0045-jump-game-ii` |

## 上一批新增题目（3）

| 题号 | 标题 | 目录 |
|---|---|---|
| 4132 | Valid Prefix Sum Rearrangement | `4132-valid-prefix-sum-rearrangement` |
| 4133 | Longest Mirror Subsequence | `4133-longest-mirror-subsequence` |
| 4137 | Sort Array Using Prefix Reversals II | `4137-sort-array-using-prefix-reversals-ii` |

## 更早一批新增题目（8）

| 题号 | 标题 | 目录 |
|---|---|---|
| 4126 | Count Valid K-Distance Strings | `4126-count-valid-k-distance-strings` |
| 4127 | Maximum Billboard Revenue | `4127-maximum-billboard-revenue` |
| 4128 | Weighted Range Sum Queries | `4128-weighted-range-sum-queries` |
| 4130 | Time Needed to Receive Candy | `4130-time-needed-to-receive-candy` |
| 4131 | Decrypt the Message | `4131-decrypt-the-message` |
| 4134 | K-Step Array Simulation | `4134-k-step-array-simulation` |
| 4135 | Minimum Steps to Target Cell | `4135-minimum-steps-to-target-cell` |
| 4136 | Minimum Operations to Make Array Palindromic | `4136-minimum-operations-to-make-array-palindromic` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 3715 | Sum of Perfect Square Ancestors | `3715-sum-of-perfect-square-ancestors` |
| 3718 | Smallest Missing Multiple of K | `3718-smallest-missing-multiple-of-k` |
| 3719 | Longest Balanced Subarray I | `3719-longest-balanced-subarray-i` |
| 3720 | Lexicographically Smallest Permutation Greater Than Target | `3720-lexicographically-smallest-permutation-greater-than-target` |
| 3722 | Lexicographically Smallest String After Reverse | `3722-lexicographically-smallest-string-after-reverse` |
| 3723 | Maximize Sum of Squares of Digits | `3723-maximize-sum-of-squares-of-digits` |
| 3724 | Minimum Operations to Transform Array | `3724-minimum-operations-to-transform-array` |
| 3725 | Count Ways to Choose Coprime Integers from Rows | `3725-count-ways-to-choose-coprime-integers-from-rows` |
| 3726 | Remove Zeros in Decimal Representation | `3726-remove-zeros-in-decimal-representation` |
| 3727 | Maximum Alternating Sum of Squares | `3727-maximum-alternating-sum-of-squares` |
| 3728 | Stable Subarrays With Equal Boundary and Interior Sum | `3728-stable-subarrays-with-equal-boundary-and-interior-sum` |
| 3731 | Find Missing Elements | `3731-find-missing-elements` |
| 3732 | Maximum Product of Three Elements After One Replacement | `3732-maximum-product-of-three-elements-after-one-replacement` |
| 3733 | Minimum Time to Complete All Deliveries | `3733-minimum-time-to-complete-all-deliveries` |
| 3734 | Lexicographically Smallest Palindromic Permutation Greater Than Target | `3734-lexicographically-smallest-palindromic-permutation-greater-than-target` |
| 3736 | Minimum Moves to Equal Array Elements III | `3736-minimum-moves-to-equal-array-elements-iii` |
| 3737 | Count Subarrays With Majority Element I | `3737-count-subarrays-with-majority-element-i` |
| 3738 | Longest Non-Decreasing Subarray After Replacing At Most One Element | `3738-longest-non-decreasing-subarray-after-replacing-at-most-one-element` |
| 3739 | Count Subarrays With Majority Element II | `3739-count-subarrays-with-majority-element-ii` |
| 3740 | Minimum Distance Between Three Equal Elements I | `3740-minimum-distance-between-three-equal-elements-i` |
| 3741 | Minimum Distance Between Three Equal Elements II | `3741-minimum-distance-between-three-equal-elements-ii` |
| 3742 | Maximum Path Score in a Grid | `3742-maximum-path-score-in-a-grid` |
| 3745 | Maximize Expression of Three Elements | `3745-maximize-expression-of-three-elements` |
| 3746 | Minimum String Length After Balanced Removals | `3746-minimum-string-length-after-balanced-removals` |
| 3747 | Count Distinct Integers After Removing Zeros | `3747-count-distinct-integers-after-removing-zeros` |
| 3751 | Total Waviness of Numbers in Range I | `3751-total-waviness-of-numbers-in-range-i` |
| 3755 | Find Maximum Balanced XOR Subarray Length | `3755-find-maximum-balanced-xor-subarray-length` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 2026-12-12 | 29 | 1948 | 按题号升序（3715 - 3755 区间中的免费题，跳过 SQL/pandas/设计类题目） |
| 3111 | Minimum Rectangles to Cover Points | `3111-minimum-rectangles-to-cover-points` |
| 3113 | Find the Number of Subarrays Where Boundary Elements Are Maximum | `3113-find-the-number-of-subarrays-where-boundary-elements-are-maximum` |
| 3129 | Find All Possible Stable Binary Arrays I | `3129-find-all-possible-stable-binary-arrays-i` |
| 3144 | Minimum Substring Partition of Equal Character Frequency | `3144-minimum-substring-partition-of-equal-character-frequency` |
| 3169 | Count Days Without Meetings | `3169-count-days-without-meetings` |
| 3170 | Lexicographically Minimum String After Removing Stars | `3170-lexicographically-minimum-string-after-removing-stars` |
| 3171 | Find Subarray With Bitwise OR Closest to K | `3171-find-subarray-with-bitwise-or-closest-to-k` |
| 3175 | Find the First Player to Win K Games in a Row | `3175-find-the-first-player-to-win-k-games-in-a-row` |
| 3176 | Find the Maximum Length of a Good Subsequence I | `3176-find-the-maximum-length-of-a-good-subsequence-i` |
| 3179 | Find the N-th Value After K Seconds | `3179-find-the-n-th-value-after-k-seconds` |
| 3180 | Maximum Total Reward Using Operations I | `3180-maximum-total-reward-using-operations-i` |
| 3193 | Count the Number of Inversions | `3193-count-the-number-of-inversions` |
| 3194 | Minimum Average of Smallest and Largest Elements | `3194-minimum-average-of-smallest-and-largest-elements` |
| 3217 | Delete Nodes From Linked List Present in Array | `3217-delete-nodes-from-linked-list-present-in-array` |
| 3291 | Minimum Number of Valid Strings to Form Target I | `3291-minimum-number-of-valid-strings-to-form-target-i` |
| 3302 | Find the Lexicographically Smallest Valid Sequence | `3302-find-the-lexicographically-smallest-valid-sequence` |
| 3362 | Zero Array Transformation III | `3362-zero-array-transformation-iii` |
| 3404 | Count Special Subsequences | `3404-count-special-subsequences` |
| 3409 | Longest Subsequence With Decreasing Adjacent Difference | `3409-longest-subsequence-with-decreasing-adjacent-difference` |
| 3448 | Count Substrings Divisible By Last Digit | `3448-count-substrings-divisible-by-last-digit` |
| 3453 | Separate Squares I | `3453-separate-squares-i` |
| 3458 | Select K Disjoint Special Substrings | `3458-select-k-disjoint-special-substrings` |
| 3489 | Zero Array Transformation IV | `3489-zero-array-transformation-iv` |
| 3524 | Find X Value of Array I | `3524-find-x-value-of-array-i` |
| 3634 | Minimum Removals to Balance Array | `3634-minimum-removals-to-balance-array` |
| 3638 | Maximum Balanced Shipments | `3638-maximum-balanced-shipments` |
| 3669 | Balanced K-Factor Decomposition | `3669-balanced-k-factor-decomposition` |
| 3703 | Remove K-Balanced Substrings | `3703-remove-k-balanced-substrings` |
| 3714 | Longest Balanced Substring II | `3714-longest-balanced-substring-ii` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 2871 | Split Array Into Maximum Number of Subarrays | `2871-split-array-into-maximum-number-of-subarrays` |
| 2875 | Minimum Size Subarray in Infinite Array | `2875-minimum-size-subarray-in-infinite-array` |
| 2895 | Minimum Processing Time | `2895-minimum-processing-time` |
| 2896 | Apply Operations to Make Two Strings Equal | `2896-apply-operations-to-make-two-strings-equal` |
| 2897 | Apply Operations on Array to Maximize Sum of Squares | `2897-apply-operations-on-array-to-maximize-sum-of-squares` |
| 2899 | Last Visited Integers | `2899-last-visited-integers` |
| 2904 | Shortest and Lexicographically Smallest Beautiful String | `2904-shortest-and-lexicographically-smallest-beautiful-string` |
| 2909 | Minimum Sum of Mountain Triplets II | `2909-minimum-sum-of-mountain-triplets-ii` |
| 2910 | Minimum Number of Groups to Create a Valid Assignment | `2910-minimum-number-of-groups-to-create-a-valid-assignment` |
| 2913 | Subarrays Distinct Element Sum of Squares I | `2913-subarrays-distinct-element-sum-of-squares-i` |
| 2915 | Length of the Longest Subsequence That Sums to Target | `2915-length-of-the-longest-subsequence-that-sums-to-target` |
| 2917 | Find the K-or of an Array | `2917-find-the-k-or-of-an-array` |
| 2918 | Minimum Equal Sum of Two Arrays After Replacing Zeros | `2918-minimum-equal-sum-of-two-arrays-after-replacing-zeros` |
| 2924 | Find Champion II | `2924-find-champion-ii` |
| 2929 | Distribute Candies Among Children II | `2929-distribute-candies-among-children-ii` |
| 2937 | Make Three Strings Equal | `2937-make-three-strings-equal` |
| 2938 | Separate Black and White Balls | `2938-separate-black-and-white-balls` |
| 2947 | Count Beautiful Substrings I | `2947-count-beautiful-substrings-i` |
| 2961 | Double Modular Exponentiation | `2961-double-modular-exponentiation` |
| 2962 | Count Subarrays Where Max Element Appears at Least K Times | `2962-count-subarrays-where-max-element-appears-at-least-k-times` |
| 2974 | Minimum Number Game | `2974-minimum-number-game` |
| 2980 | Check if Bitwise OR Has Trailing Zeros | `2980-check-if-bitwise-or-has-trailing-zeros` |
| 2981 | Find Longest Special Substring That Occurs Thrice I | `2981-find-longest-special-substring-that-occurs-thrice-i` |
| 3001 | Minimum Moves to Capture the Queen | `3001-minimum-moves-to-capture-the-queen` |
| 3047 | Find the Largest Area of Square Inside Two Rectangles | `3047-find-the-largest-area-of-square-inside-two-rectangles` |
| 3070 | Count Submatrices with Top-Left Element and Sum Less Than k | `3070-count-submatrices-with-top-left-element-and-sum-less-than-k` |
| 3075 | Maximize Happiness of Selected Children | `3075-maximize-happiness-of-selected-children` |
| 3096 | Minimum Levels to Gain More Points | `3096-minimum-levels-to-gain-more-points` |
| 3107 | Minimum Operations to Make Median of Array Equal to K | `3107-minimum-operations-to-make-median-of-array-equal-to-k` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 2449 | Minimum Number of Operations to Make Arrays Similar | `2449-minimum-number-of-operations-to-make-arrays-similar` |
| 2488 | Count Subarrays With Median K | `2488-count-subarrays-with-median-k` |
| 2513 | Minimize the Maximum of Two Arrays | `2513-minimize-the-maximum-of-two-arrays` |
| 2527 | Find Xor-Beauty of Array | `2527-find-xor-beauty-of-array` |
| 2531 | Make Number of Distinct Characters Equal | `2531-make-number-of-distinct-characters-equal` |
| 2543 | Check if Point Is Reachable | `2543-check-if-point-is-reachable` |
| 2551 | Put Marbles in Bags | `2551-put-marbles-in-bags` |
| 2560 | House Robber IV | `2560-house-robber-iv` |
| 2567 | Minimum Score by Changing Two Elements | `2567-minimum-score-by-changing-two-elements` |
| 2568 | Minimum Impossible OR | `2568-minimum-impossible-or` |
| 2588 | Count the Number of Beautiful Subarrays | `2588-count-the-number-of-beautiful-subarrays` |
| 2654 | Minimum Number of Operations to Make All Array Elements Equal to 1 | `2654-minimum-number-of-operations-to-make-all-array-elements-equal-to-1` |
| 2680 | Maximum OR | `2680-maximum-or` |
| 2681 | Power of Heroes | `2681-power-of-heroes` |
| 2730 | Find the Longest Semi-Repetitive Substring | `2730-find-the-longest-semi-repetitive-substring` |
| 2731 | Movement of Robots | `2731-movement-of-robots` |
| 2735 | Collecting Chocolates | `2735-collecting-chocolates` |
| 2745 | Construct the Longest New String | `2745-construct-the-longest-new-string` |
| 2771 | Longest Non-decreasing Subarray From Two Arrays | `2771-longest-non-decreasing-subarray-from-two-arrays` |
| 2772 | Apply Operations to Make All Array Elements Equal to Zero | `2772-apply-operations-to-make-all-array-elements-equal-to-zero` |
| 2780 | Minimum Index of a Valid Split | `2780-minimum-index-of-a-valid-split` |
| 2789 | Largest Element in an Array after Merge Operations | `2789-largest-element-in-an-array-after-merge-operations` |
| 2826 | Sorting Three Groups | `2826-sorting-three-groups` |
| 2829 | Determine the Minimum Sum of a k-avoiding Array | `2829-determine-the-minimum-sum-of-a-k-avoiding-array` |
| 2834 | Find the Minimum Possible Sum of a Beautiful Array | `2834-find-the-minimum-possible-sum-of-a-beautiful-array` |
| 2840 | Check if Strings Can be Made Equal With Operations II | `2840-check-if-strings-can-be-made-equal-with-operations-ii` |
| 2849 | Determine if a Cell Is Reachable at a Given Time | `2849-determine-if-a-cell-is-reachable-at-a-given-time` |
| 2855 | Minimum Right Shifts to Sort the Array | `2855-minimum-right-shifts-to-sort-the-array` |
| 2856 | Minimum Array Length After Pair Removals | `2856-minimum-array-length-after-pair-removals` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 2101 | Detonate the Maximum Bombs | `2101-detonate-the-maximum-bombs` |
| 2111 | Minimum Operations to Make the Array K-Increasing | `2111-minimum-operations-to-make-the-array-k-increasing` |
| 2121 | Intervals Between Identical Elements | `2121-intervals-between-identical-elements` |
| 2136 | Earliest Possible Day of Full Bloom | `2136-earliest-possible-day-of-full-bloom` |
| 2140 | Solving Questions With Brainpower | `2140-solving-questions-with-brainpower` |
| 2141 | Maximum Running Time of N Computers | `2141-maximum-running-time-of-n-computers` |
| 2147 | Number of Ways to Divide a Long Corridor | `2147-number-of-ways-to-divide-a-long-corridor` |
| 2151 | Maximum Good People Based on Statements | `2151-maximum-good-people-based-on-statements` |
| 2156 | Find Substring With Given Hash Value | `2156-find-substring-with-given-hash-value` |
| 2172 | Maximum AND Sum of Array | `2172-maximum-and-sum-of-array` |
| 2178 | Maximum Split of Positive Even Integers | `2178-maximum-split-of-positive-even-integers` |
| 2183 | Count Array Pairs Divisible by K | `2183-count-array-pairs-divisible-by-k` |
| 2187 | Minimum Time to Complete Trips | `2187-minimum-time-to-complete-trips` |
| 2188 | Minimum Time to Finish the Race | `2188-minimum-time-to-finish-the-race` |
| 2192 | All Ancestors of a Node in a Directed Acyclic Graph | `2192-all-ancestors-of-a-node-in-a-directed-acyclic-graph` |
| 2193 | Minimum Number of Moves to Make Palindrome | `2193-minimum-number-of-moves-to-make-palindrome` |
| 2209 | Minimum White Tiles After Covering With Carpets | `2209-minimum-white-tiles-after-covering-with-carpets` |
| 2211 | Count Collisions on a Road | `2211-count-collisions-on-a-road` |
| 2217 | Find Palindrome With Fixed Length | `2217-find-palindrome-with-fixed-length` |
| 2218 | Maximum Value of K Coins From Piles | `2218-maximum-value-of-k-coins-from-piles` |
| 2222 | Number of Ways to Select Buildings | `2222-number-of-ways-to-select-buildings` |
| 2223 | Sum of Scores of Built Strings | `2223-sum-of-scores-of-built-strings` |
| 2245 | Maximum Trailing Zeros in a Cornered Path | `2245-maximum-trailing-zeros-in-a-cornered-path` |
| 2246 | Longest Path With Different Adjacent Characters | `2246-longest-path-with-different-adjacent-characters` |
| 2369 | Check if There is a Valid Partition For The Array | `2369-check-if-there-is-a-valid-partition-for-the-array` |
| 2383 | Minimum Hours of Training to Win a Competition | `2383-minimum-hours-of-training-to-win-a-competition` |
| 2401 | Longest Nice Subarray | `2401-longest-nice-subarray` |
| 2444 | Count Subarrays With Fixed Bounds | `2444-count-subarrays-with-fixed-bounds` |
| 2447 | Number of Subarrays With GCD Equal to K | `2447-number-of-subarrays-with-gcd-equal-to-k` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 1616 | Split Two Strings to Make Palindrome | `1616-split-two-strings-to-make-palindrome` |
| 1619 | Mean of Array After Removing Some Elements | `1619-mean-of-array-after-removing-some-elements` |
| 1621 | Number of Sets of K Non-Overlapping Line Segments | `1621-number-of-sets-of-k-non-overlapping-line-segments` |
| 1625 | Lexicographically Smallest String After Applying Operations | `1625-lexicographically-smallest-string-after-applying-operations` |
| 1626 | Best Team With No Conflicts | `1626-best-team-with-no-conflicts` |
| 1631 | Path With Minimum Effort | `1631-path-with-minimum-effort` |
| 1636 | Sort Array by Increasing Frequency | `1636-sort-array-by-increasing-frequency` |
| 1637 | Widest Vertical Area Between Two Points Containing No Points | `1637-widest-vertical-area-between-two-points-containing-no-points` |
| 1642 | Furthest Building You Can Reach | `1642-furthest-building-you-can-reach` |
| 1648 | Sell Diminishing-Valued Colored Balls | `1648-sell-diminishing-valued-colored-balls` |
| 1654 | Minimum Jumps to Reach Home | `1654-minimum-jumps-to-reach-home` |
| 1679 | Max Number of K-Sum Pairs | `1679-max-number-of-k-sum-pairs` |
| 1690 | Stone Game VII | `1690-stone-game-vii` |
| 1696 | Jump Game VI | `1696-jump-game-vi` |
| 1701 | Average Waiting Time | `1701-average-waiting-time` |
| 1705 | Maximum Number of Eaten Apples | `1705-maximum-number-of-eaten-apples` |
| 1718 | Construct the Lexicographically Largest Valid Sequence | `1718-construct-the-lexicographically-largest-valid-sequence` |
| 1727 | Largest Submatrix With Rearrangements | `1727-largest-submatrix-with-rearrangements` |
| 1738 | Find Kth Largest XOR Coordinate Value | `1738-find-kth-largest-xor-coordinate-value` |
| 1765 | Map of Highest Peak | `1765-map-of-highest-peak` |
| 1792 | Maximum Average Pass Ratio | `1792-maximum-average-pass-ratio` |
| 1861 | Rotating the Box | `1861-rotating-the-box` |
| 1870 | Minimum Speed to Arrive on Time | `1870-minimum-speed-to-arrive-on-time` |
| 1895 | Largest Magic Square | `1895-largest-magic-square` |
| 1899 | Merge Triplets to Form Target Triplet | `1899-merge-triplets-to-form-target-triplet` |
| 1914 | Cyclically Rotating a Grid | `1914-cyclically-rotating-a-grid` |
| 1915 | Number of Wonderful Substrings | `1915-number-of-wonderful-substrings` |
| 2037 | Minimum Number of Moves to Seat Everyone | `2037-minimum-number-of-moves-to-seat-everyone` |
| 2099 | Find Subsequence of Length K With the Largest Sum | `2099-find-subsequence-of-length-k-with-the-largest-sum` |

## 上一批新增题目（12）

| 题号 | 标题 | 目录 |
|---|---|---|
| 1559 | Detect Cycles in 2D Grid | `1559-detect-cycles-in-2d-grid` |
| 1562 | Find Latest Group of Size M | `1562-find-latest-group-of-size-m` |
| 1567 | Maximum Length of Subarray With Positive Product | `1567-maximum-length-of-subarray-with-positive-product` |
| 1574 | Shortest Subarray to be Removed to Make Array Sorted | `1574-shortest-subarray-to-be-removed-to-make-array-sorted` |
| 1578 | Minimum Time to Make Rope Colorful | `1578-minimum-time-to-make-rope-colorful` |
| 1583 | Count Unhappy Friends | `1583-count-unhappy-friends` |
| 1584 | Min Cost to Connect All Points | `1584-min-cost-to-connect-all-points` |
| 1589 | Maximum Sum Obtained of Any Permutation | `1589-maximum-sum-obtained-of-any-permutation` |
| 1593 | Split a String Into the Max Number of Unique Substrings | `1593-split-a-string-into-the-max-number-of-unique-substrings` |
| 1594 | Maximum Non Negative Product in a Matrix | `1594-maximum-non-negative-product-in-a-matrix` |
| 1604 | Alert Using Same Key-Card Three or More Times in a One Hour Period | `1604-alert-using-same-key-card-three-or-more-times-in-a-one-hour-period` |
| 1605 | Find Valid Matrix Given Row and Column Sums | `1605-find-valid-matrix-given-row-and-column-sums` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 1424 | Diagonal Traverse II | `1424-diagonal-traverse-ii` |
| 1425 | Constrained Subsequence Sum | `1425-constrained-subsequence-sum` |
| 1432 | Max Difference You Can Get From Changing an Integer | `1432-max-difference-you-can-get-from-changing-an-integer` |
| 1433 | Check If a String Can Break Another String | `1433-check-if-a-string-can-break-another-string` |
| 1438 | Longest Continuous Subarray With Absolute Diff Less Than or Equal to Limit | `1438-longest-continuous-subarray-with-absolute-diff-less-than-or-equal-to-limit` |
| 1449 | Form Largest Integer With Digits That Add up to Target | `1449-form-largest-integer-with-digits-that-add-up-to-target` |
| 1458 | Max Dot Product of Two Subsequences | `1458-max-dot-product-of-two-subsequences` |
| 1462 | Course Schedule IV | `1462-course-schedule-iv` |
| 1463 | Cherry Pickup II | `1463-cherry-pickup-ii` |
| 1465 | Maximum Area of a Piece of Cake After Horizontal and Vertical Cuts | `1465-maximum-area-of-a-piece-of-cake-after-horizontal-and-vertical-cuts` |
| 1466 | Reorder Routes to Make All Paths Lead to the City Zero | `1466-reorder-routes-to-make-all-paths-lead-to-the-city-zero` |
| 1473 | Paint House III | `1473-paint-house-iii` |
| 1477 | Find Two Non-overlapping Sub-arrays Each With Target Sum | `1477-find-two-non-overlapping-sub-arrays-each-with-target-sum` |
| 1482 | Minimum Number of Days to Make m Bouquets | `1482-minimum-number-of-days-to-make-m-bouquets` |
| 1487 | Making File Names Unique | `1487-making-file-names-unique` |
| 1488 | Avoid Flood in The City | `1488-avoid-flood-in-the-city` |
| 1493 | Longest Subarray of 1's After Deleting One Element | `1493-longest-subarray-of-1s-after-deleting-one-element` |
| 1498 | Number of Subsequences That Satisfy the Given Sum Condition | `1498-number-of-subsequences-that-satisfy-the-given-sum-condition` |
| 1499 | Max Value of Equation | `1499-max-value-of-equation` |
| 1504 | Count Submatrices With All Ones | `1504-count-submatrices-with-all-ones` |
| 1508 | Range Sum of Sorted Subarray Sums | `1508-range-sum-of-sorted-subarray-sums` |
| 1510 | Stone Game IV | `1510-stone-game-iv` |
| 1514 | Path with Maximum Probability | `1514-path-with-maximum-probability` |
| 1525 | Number of Good Ways to Split a String | `1525-number-of-good-ways-to-split-a-string` |
| 1526 | Minimum Number of Increments on Subarrays to Form a Target Array | `1526-minimum-number-of-increments-on-subarrays-to-form-a-target-array` |
| 1530 | Number of Good Leaf Nodes Pairs | `1530-number-of-good-leaf-nodes-pairs` |
| 1536 | Minimum Swaps to Arrange a Binary Grid | `1536-minimum-swaps-to-arrange-a-binary-grid` |
| 1541 | Minimum Insertions to Balance a Parentheses String | `1541-minimum-insertions-to-balance-a-parentheses-string` |
| 1552 | Magnetic Force Between Two Balls | `1552-magnetic-force-between-two-balls` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 1209 | Remove All Adjacent Duplicates in String II | `1209-remove-all-adjacent-duplicates-in-string-ii` |
| 1210 | Minimum Moves to Reach Target with Rotations | `1210-minimum-moves-to-reach-target-with-rotations` |
| 1217 | Minimum Cost to Move Chips to The Same Position | `1217-minimum-cost-to-move-chips-to-the-same-position` |
| 1218 | Longest Arithmetic Subsequence of Given Difference | `1218-longest-arithmetic-subsequence-of-given-difference` |
| 1219 | Path with Maximum Gold | `1219-path-with-maximum-gold` |
| 1220 | Count Vowels Permutation | `1220-count-vowels-permutation` |
| 1222 | Queens That Can Attack the King | `1222-queens-that-can-attack-the-king` |
| 1223 | Dice Roll Simulation | `1223-dice-roll-simulation` |
| 1224 | Maximum Equal Frequency | `1224-maximum-equal-frequency` |
| 1233 | Remove Sub-Folders from the Filesystem | `1233-remove-sub-folders-from-the-filesystem` |
| 1235 | Maximum Profit in Job Scheduling | `1235-maximum-profit-in-job-scheduling` |
| 1237 | Find Positive Integer Solution for a Given Equation | `1237-find-positive-integer-solution-for-a-given-equation` |
| 1238 | Circular Permutation in Binary Representation | `1238-circular-permutation-in-binary-representation` |
| 1239 | Maximum Length of a Concatenated String with Unique Characters | `1239-maximum-length-of-a-concatenated-string-with-unique-characters` |
| 1240 | Tiling a Rectangle with the Fewest Squares | `1240-tiling-a-rectangle-with-the-fewest-squares` |
| 1247 | Minimum Swaps to Make Strings Equal | `1247-minimum-swaps-to-make-strings-equal` |
| 1248 | Count Number of Nice Subarrays | `1248-count-number-of-nice-subarrays` |
| 1249 | Minimum Remove to Make Valid Parentheses | `1249-minimum-remove-to-make-valid-parentheses` |
| 1250 | Check If It Is a Good Array | `1250-check-if-it-is-a-good-array` |
| 1253 | Reconstruct a 2-Row Binary Matrix | `1253-reconstruct-a-2-row-binary-matrix` |
| 1254 | Number of Closed Islands | `1254-number-of-closed-islands` |
| 1255 | Maximum Score Words Formed by Letters | `1255-maximum-score-words-formed-by-letters` |
| 1260 | Shift 2D Grid | `1260-shift-2d-grid` |
| 1262 | Greatest Sum Divisible by Three | `1262-greatest-sum-divisible-by-three` |
| 1263 | Minimum Push Box | `1263-minimum-push-box` |
| 1267 | Count Servers that Communicate | `1267-count-servers-that-communicate` |
| 1268 | Search Suggestions System | `1268-search-suggestions-system` |
| 1269 | Number of Ways to Stay in the Same Place After Some Steps | `1269-number-of-ways-to-stay-in-the-same-place-after-some-steps` |
| 1276 | Number of Burgers with No Waste of Ingredients | `1276-number-of-burgers-with-no-waste-of-ingredients` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 1095 | Find in Mountain Array | `1095-find-in-mountain-array` |
| 1105 | Filling Bookcase Shelves | `1105-filling-bookcase-shelves` |
| 1106 | Parsing A Boolean Expression | `1106-parsing-a-boolean-expression` |
| 1109 | Corporate Flight Bookings | `1109-corporate-flight-bookings` |
| 1110 | Delete Nodes And Return Forest | `1110-delete-nodes-and-return-forest` |
| 1111 | Maximum Nesting Depth of Two Valid Parentheses Strings | `1111-maximum-nesting-depth-of-two-valid-parentheses-strings` |
| 1123 | Lowest Common Ancestor of Deepest Leaves | `1123-lowest-common-ancestor-of-deepest-leaves` |
| 1124 | Longest Well-Performing Interval | `1124-longest-well-performing-interval` |
| 1125 | Smallest Sufficient Team | `1125-smallest-sufficient-team` |
| 1129 | Shortest Path with Alternating Colors | `1129-shortest-path-with-alternating-colors` |
| 1131 | Maximum of Absolute Value Expression | `1131-maximum-of-absolute-value-expression` |
| 1138 | Alphabet Board Path | `1138-alphabet-board-path` |
| 1139 | Largest 1-Bordered Square | `1139-largest-1-bordered-square` |
| 1140 | Stone Game II | `1140-stone-game-ii` |
| 1144 | Decrease Elements To Make Array Zigzag | `1144-decrease-elements-to-make-array-zigzag` |
| 1147 | Longest Chunked Palindrome Decomposition | `1147-longest-chunked-palindrome-decomposition` |
| 1155 | Number of Dice Rolls With Target Sum | `1155-number-of-dice-rolls-with-target-sum` |
| 1160 | Find Words That Can Be Formed by Characters | `1160-find-words-that-can-be-formed-by-characters` |
| 1161 | Maximum Level Sum of a Binary Tree | `1161-maximum-level-sum-of-a-binary-tree` |
| 1162 | As Far from Land as Possible | `1162-as-far-from-land-as-possible` |
| 1169 | Invalid Transactions | `1169-invalid-transactions` |
| 1170 | Compare Strings by Frequency of the Smallest Character | `1170-compare-strings-by-frequency-of-the-smallest-character` |
| 1186 | Maximum Subarray Sum with One Deletion | `1186-maximum-subarray-sum-with-one-deletion` |
| 1187 | Make Array Strictly Increasing | `1187-make-array-strictly-increasing` |
| 1191 | K-Concatenation Maximum Sum | `1191-k-concatenation-maximum-sum` |
| 1192 | Critical Connections in a Network | `1192-critical-connections-in-a-network` |
| 1201 | Ugly Number III | `1201-ugly-number-iii` |
| 1202 | Smallest String With Swaps | `1202-smallest-string-with-swaps` |
| 1203 | Sort Items by Groups Respecting Dependencies | `1203-sort-items-by-groups-respecting-dependencies` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 1029 | Two City Scheduling | `1029-two-city-scheduling` |
| 1030 | Matrix Cells in Distance Order | `1030-matrix-cells-in-distance-order` |
| 1031 | Maximum Sum of Two Non-Overlapping Subarrays | `1031-maximum-sum-of-two-non-overlapping-subarrays` |
| 1032 | Stream of Characters | `1032-stream-of-characters` |
| 1033 | Moving Stones Until Consecutive | `1033-moving-stones-until-consecutive` |
| 1034 | Coloring A Border | `1034-coloring-a-border` |
| 1035 | Uncrossed Lines | `1035-uncrossed-lines` |
| 1036 | Escape a Large Maze | `1036-escape-a-large-maze` |
| 1039 | Minimum Score Triangulation of Polygon | `1039-minimum-score-triangulation-of-polygon` |
| 1040 | Moving Stones Until Consecutive II | `1040-moving-stones-until-consecutive-ii` |
| 1041 | Robot Bounded In Circle | `1041-robot-bounded-in-circle` |
| 1042 | Flower Planting With No Adjacent | `1042-flower-planting-with-no-adjacent` |
| 1043 | Partition Array for Maximum Sum | `1043-partition-array-for-maximum-sum` |
| 1048 | Longest String Chain | `1048-longest-string-chain` |
| 1049 | Last Stone Weight II | `1049-last-stone-weight-ii` |
| 1052 | Grumpy Bookstore Owner | `1052-grumpy-bookstore-owner` |
| 1053 | Previous Permutation With One Swap | `1053-previous-permutation-with-one-swap` |
| 1054 | Distant Barcodes | `1054-distant-barcodes` |
| 1072 | Flip Columns For Maximum Number of Equal Rows | `1072-flip-columns-for-maximum-number-of-equal-rows` |
| 1073 | Adding Two Negabinary Numbers | `1073-adding-two-negabinary-numbers` |
| 1074 | Number of Submatrices That Sum to Target | `1074-number-of-submatrices-that-sum-to-target` |
| 1079 | Letter Tile Possibilities | `1079-letter-tile-possibilities` |
| 1080 | Insufficient Nodes in Root to Leaf Paths | `1080-insufficient-nodes-in-root-to-leaf-paths` |
| 1081 | Smallest Subsequence of Distinct Characters | `1081-smallest-subsequence-of-distinct-characters` |
| 1090 | Largest Values From Labels | `1090-largest-values-from-labels` |
| 1091 | Shortest Path in Binary Matrix | `1091-shortest-path-in-binary-matrix` |
| 1092 | Shortest Common Supersequence | `1092-shortest-common-supersequence` |
| 1093 | Statistics from a Large Sample | `1093-statistics-from-a-large-sample` |
| 1094 | Car Pooling | `1094-car-pooling` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 981 | Time Based Key-Value Store | `0981-time-based-key-value-store` |
| 982 | Triples with Bitwise AND Equal To Zero | `0982-triples-with-bitwise-and-equal-to-zero` |
| 983 | Minimum Cost For Tickets | `0983-minimum-cost-for-tickets` |
| 984 | String Without AAA or BBB | `0984-string-without-aaa-or-bbb` |
| 986 | Interval List Intersections | `0986-interval-list-intersections` |
| 988 | Smallest String Starting From Leaf | `0988-smallest-string-starting-from-leaf` |
| 990 | Satisfiability of Equality Equations | `0990-satisfiability-of-equality-equations` |
| 991 | Broken Calculator | `0991-broken-calculator` |
| 992 | Subarrays with K Different Integers | `0992-subarrays-with-k-different-integers` |
| 994 | Rotting Oranges | `0994-rotting-oranges` |
| 995 | Minimum Number of K Consecutive Bit Flips | `0995-minimum-number-of-k-consecutive-bit-flips` |
| 996 | Number of Squareful Arrays | `0996-number-of-squareful-arrays` |
| 1000 | Minimum Cost to Merge Stones | `1000-minimum-cost-to-merge-stones` |
| 1001 | Grid Illumination | `1001-grid-illumination` |
| 1004 | Max Consecutive Ones III | `1004-max-consecutive-ones-iii` |
| 1006 | Clumsy Factorial | `1006-clumsy-factorial` |
| 1007 | Minimum Domino Rotations For Equal Row | `1007-minimum-domino-rotations-for-equal-row` |
| 1010 | Pairs of Songs With Total Durations Divisible by 60 | `1010-pairs-of-songs-with-total-durations-divisible-by-60` |
| 1011 | Capacity To Ship Packages Within D Days | `1011-capacity-to-ship-packages-within-d-days` |
| 1012 | Numbers With Repeated Digits | `1012-numbers-with-repeated-digits` |
| 1013 | Partition Array Into Three Parts With Equal Sum | `1013-partition-array-into-three-parts-with-equal-sum` |
| 1014 | Best Sightseeing Pair | `1014-best-sightseeing-pair` |
| 1015 | Smallest Integer Divisible by K | `1015-smallest-integer-divisible-by-k` |
| 1017 | Convert to Base -2 | `1017-convert-to-base-2` |
| 1020 | Number of Enclaves | `1020-number-of-enclaves` |
| 1023 | Camelcase Matching | `1023-camelcase-matching` |
| 1024 | Video Stitching | `1024-video-stitching` |
| 1026 | Maximum Difference Between Node and Ancestor | `1026-maximum-difference-between-node-and-ancestor` |
| 1027 | Longest Arithmetic Subsequence | `1027-longest-arithmetic-subsequence` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 915 | Partition Array into Disjoint Intervals | `0915-partition-array-into-disjoint-intervals` |
| 916 | Word Subsets | `0916-word-subsets` |
| 918 | Maximum Sum Circular Subarray | `0918-maximum-sum-circular-subarray` |
| 923 | 3Sum With Multiplicity | `0923-3sum-with-multiplicity` |
| 926 | Flip String to Monotone Increasing | `0926-flip-string-to-monotone-increasing` |
| 927 | Three Equal Parts | `0927-three-equal-parts` |
| 930 | Binary Subarrays With Sum | `0930-binary-subarrays-with-sum` |
| 931 | Minimum Falling Path Sum | `0931-minimum-falling-path-sum` |
| 932 | Beautiful Array | `0932-beautiful-array` |
| 933 | Number of Recent Calls | `0933-number-of-recent-calls` |
| 934 | Shortest Bridge | `0934-shortest-bridge` |
| 935 | Knight Dialer | `0935-knight-dialer` |
| 937 | Reorder Data in Log Files | `0937-reorder-data-in-log-files` |
| 939 | Minimum Area Rectangle | `0939-minimum-area-rectangle` |
| 944 | Delete Columns to Make Sorted | `0944-delete-columns-to-make-sorted` |
| 945 | Minimum Increment to Make Array Unique | `0945-minimum-increment-to-make-array-unique` |
| 946 | Validate Stack Sequences | `0946-validate-stack-sequences` |
| 948 | Bag of Tokens | `0948-bag-of-tokens` |
| 949 | Largest Time for Given Digits | `0949-largest-time-for-given-digits` |
| 950 | Reveal Cards In Increasing Order | `0950-reveal-cards-in-increasing-order` |
| 953 | Verifying an Alien Dictionary | `0953-verifying-an-alien-dictionary` |
| 957 | Prison Cells After N Days | `0957-prison-cells-after-n-days` |
| 962 | Maximum Width Ramp | `0962-maximum-width-ramp` |
| 967 | Numbers With Same Consecutive Differences | `0967-numbers-with-same-consecutive-differences` |
| 969 | Pancake Sorting | `0969-pancake-sorting` |
| 970 | Powerful Integers | `0970-powerful-integers` |
| 974 | Subarray Sums Divisible by K | `0974-subarray-sums-divisible-by-k` |
| 978 | Longest Turbulent Subarray | `0978-longest-turbulent-subarray` |
| 980 | Unique Paths III | `0980-unique-paths-iii` |

## 上一批新增题目（29）

| 题号 | 标题 | 目录 |
|---|---|---|
| 840 | Magic Squares In Grid | `0840-magic-squares-in-grid` |
| 841 | Keys and Rooms | `0841-keys-and-rooms` |
| 845 | Longest Mountain in Array | `0845-longest-mountain-in-array` |
| 846 | Hand of Straights | `0846-hand-of-straights` |
| 848 | Shifting Letters | `0848-shifting-letters` |
| 849 | Maximize Distance to Closest Person | `0849-maximize-distance-to-closest-person` |
| 851 | Loud and Rich | `0851-loud-and-rich` |
| 856 | Score of Parentheses | `0856-score-of-parentheses` |
| 858 | Mirror Reflection | `0858-mirror-reflection` |
| 859 | Buddy Strings | `0859-buddy-strings` |
| 861 | Score After Flipping Matrix | `0861-score-after-flipping-matrix` |
| 869 | Reordered Power of 2 | `0869-reordered-power-of-2` |
| 870 | Advantage Shuffle | `0870-advantage-shuffle` |
| 873 | Length of Longest Fibonacci Subsequence | `0873-length-of-longest-fibonacci-subsequence` |
| 874 | Walking Robot Simulation | `0874-walking-robot-simulation` |
| 875 | Koko Eating Bananas | `0875-koko-eating-bananas` |
| 877 | Stone Game | `0877-stone-game` |
| 881 | Boats to Save People | `0881-boats-to-save-people` |
| 883 | Projection Area of 3D Shapes | `0883-projection-area-of-3d-shapes` |
| 885 | Spiral Matrix III | `0885-spiral-matrix-iii` |
| 886 | Possible Bipartition | `0886-possible-bipartition` |
| 890 | Find and Replace Pattern | `0890-find-and-replace-pattern` |
| 892 | Surface Area of 3D Shapes | `0892-surface-area-of-3d-shapes` |
| 893 | Groups of Special-Equivalent Strings | `0893-groups-of-special-equivalent-strings` |
| 899 | Orderly Queue | `0899-orderly-queue` |
| 904 | Fruit Into Baskets | `0904-fruit-into-baskets` |
| 907 | Sum of Subarray Minimums | `0907-sum-of-subarray-minimums` |
| 910 | Smallest Range II | `0910-smallest-range-ii` |
| 914 | X of a Kind in a Deck of Cards | `0914-x-of-a-kind-in-a-deck-of-cards` |
## 更早一批新增题目（8）

| 题号 | 标题 | 目录 |
|---|---|---|
| 809 | Expressive Words | `0809-expressive-words` |
| 810 | Chalkboard XOR Game | `0810-chalkboard-xor-game` |
| 812 | Largest Triangle Area | `0812-largest-triangle-area` |
| 822 | Card Flipping Game | `0822-card-flipping-game` |
| 825 | Friends Of Appropriate Ages | `0825-friends-of-appropriate-ages` |
| 829 | Consecutive Numbers Sum | `0829-consecutive-numbers-sum` |
| 831 | Masking Personal Information | `0831-masking-personal-information` |
| 838 | Push Dominoes | `0838-push-dominoes` |

## 上一批新增题目（19）

| 题号 | 标题 | 目录 |
|---|---|---|
| 773 | Sliding Puzzle | `0773-sliding-puzzle` |
| 775 | Global and Local Inversions | `0775-global-and-local-inversions` |
| 777 | Swap Adjacent in LR String | `0777-swap-adjacent-in-lr-string` |
| 778 | Swim in Rising Water | `0778-swim-in-rising-water` |
| 779 | K-th Symbol in Grammar | `0779-k-th-symbol-in-grammar` |
| 780 | Reaching Points | `0780-reaching-points` |
| 781 | Rabbits in Forest | `0781-rabbits-in-forest` |
| 784 | Letter Case Permutation | `0784-letter-case-permutation` |
| 787 | Cheapest Flights Within K Stops | `0787-cheapest-flights-within-k-stops` |
| 788 | Rotated Digits | `0788-rotated-digits` |
| 789 | Escape The Ghosts | `0789-escape-the-ghosts` |
| 790 | Domino and Tromino Tiling | `0790-domino-and-tromino-tiling` |
| 791 | Custom Sort String | `0791-custom-sort-string` |
| 792 | Number of Matching Subsequences | `0792-number-of-matching-subsequences` |
| 794 | Valid Tic-Tac-Toe State | `0794-valid-tic-tac-toe-state` |
| 795 | Number of Subarrays with Bounded Maximum | `0795-number-of-subarrays-with-bounded-maximum` |
| 797 | All Paths From Source to Target | `0797-all-paths-from-source-to-target` |
| 799 | Champagne Tower | `0799-champagne-tower` |
| 807 | Max Increase to Keep City Skyline | `0807-max-increase-to-keep-city-skyline` |

## 上一批新增题目（14）

| 题号 | 题目 | 目录 |
|---|---|---|
| 748 | Shortest Completing Word | `0748-shortest-completing-word` |
| 749 | Contain Virus | `0749-contain-virus` |
| 752 | Open the Lock | `0752-open-the-lock` |
| 753 | Cracking the Safe | `0753-cracking-the-safe` |
| 754 | Reach a Number | `0754-reach-a-number` |
| 756 | Pyramid Transition Matrix | `0756-pyramid-transition-matrix` |
| 757 | Set Intersection Size At Least Two | `0757-set-intersection-size-at-least-two` |
| 761 | Special Binary String | `0761-special-binary-string` |
| 763 | Partition Labels | `0763-partition-labels` |
| 764 | Largest Plus Sign | `0764-largest-plus-sign` |
| 765 | Couples Holding Hands | `0765-couples-holding-hands` |
| 767 | Reorganize String | `0767-reorganize-string` |
| 768 | Max Chunks To Make Sorted II | `0768-max-chunks-to-make-sorted-ii` |
| 769 | Max Chunks To Make Sorted | `0769-max-chunks-to-make-sorted` |

## 上一批新增题目（10）

| 题号 | 题目 | 目录 |
|---|---|---|
| 1343 | Number of Sub-arrays of Size K and Average Greater than or Equal to Threshold | `1343-number-of-sub-arrays-of-size-k-and-average-greater-than-or-equal-to-threshold` |
| 999 | Available Captures for Rook | `0999-available-captures-for-rook` |
| 3857 | Minimum Cost to Split into Ones | `3857-minimum-cost-to-split-into-ones` |
| 1344 | Angle Between Hands of a Clock | `1344-angle-between-hands-of-a-clock` |
| 1476 | Subrectangle Queries | `1476-subrectangle-queries` |
| 3979 | Maximum Valid Pair Sum | `3979-maximum-valid-pair-sum` |
| 1324 | Print Words Vertically | `1324-print-words-vertically` |
| 2373 | Largest Local Values in a Matrix | `2373-largest-local-values-in-a-matrix` |
| 1471 | The k Strongest Values in an Array | `1471-the-k-strongest-values-in-an-array` |
| 1128 | Number of Equivalent Domino Pairs | `1128-number-of-equivalent-domino-pairs` |

## 上一批新增题目（10）

| 题号 | 题目 | 目录 |
|---|---|---|
| 2545 | Sort the Students by Their Kth Score | `2545-sort-the-students-by-their-kth-score` |
| 819 | Most Common Word | `0819-most-common-word` |
| 953 | Verifying an Alien Dictionary | `0953-verifying-an-alien-dictionary` |
| 1338 | Reduce Array Size to The Half | `1338-reduce-array-size-to-the-half` |
| 2022 | Convert 1D Array Into 2D Array | `2022-convert-1d-array-into-2d-array` |
| 804 | Unique Morse Code Words | `0804-unique-morse-code-words` |
| 1710 | Maximum Units on a Truck | `1710-maximum-units-on-a-truck` |
| 2500 | Delete Greatest Value in Each Row | `2500-delete-greatest-value-in-each-row` |
| 3963 | Create Grid With Exactly One Path | `3963-create-grid-with-exactly-one-path` |
| 2225 | Find Players With Zero or One Losses | `2225-find-players-with-zero-or-one-losses` |

## 上一批新增题目（10）

| 题号 | 题目 | 目录 |
|---|---|---|
| 4120 | Count Dominant Elements | `4120-count-dominant-elements` |
| 4125 | Find the Mirror Exception | `4125-find-the-mirror-exception` |
| 2785 | Sort Vowels in a String | `2785-sort-vowels-in-a-string` |
| 1447 | Simplified Fractions | `1447-simplified-fractions` |
| 2363 | Merge Similar Items | `2363-merge-similar-items` |
| 2138 | Divide a String Into Groups of Size k | `2138-divide-a-string-into-groups-of-size-k` |
| 1078 | Occurrences After Bigram | `1078-occurrences-after-bigram` |
| 3968 | Maximum Manhattan Distance After All Moves | `3968-maximum-manhattan-distance-after-all-moves` |
| 2570 | Merge Two 2D Arrays by Summing Values | `2570-merge-two-2d-arrays-by-summing-values` |
| 1481 | Least Number of Unique Integers after K Removals | `1481-least-number-of-unique-integers-after-k-removals` |



## 上一批新增题目（10）

| 题号 | 题目 | 目录 |
|---|---|---|
| 3875 | Construct Uniform Parity Array I | `3875-construct-uniform-parity-array-i` |
| 2788 | Split Strings by Separator | `2788-split-strings-by-separator` |
| 832 | Flipping an Image | `0832-flipping-an-image` |
| 4052 | Cyclically Shift Rows and Columns | `4052-cyclically-shift-rows-and-columns` |
| 1833 | Maximum Ice Cream Bars | `1833-maximum-ice-cream-bars` |
| 2194 | Cells in a Range on an Excel Sheet | `2194-cells-in-a-range-on-an-excel-sheet` |
| 2177 | Find Three Consecutive Integers That Sum to a Given Number | `2177-find-three-consecutive-integers-that-sum-to-a-given-number` |
| 884 | Uncommon Words from Two Sentences | `0884-uncommon-words-from-two-sentences` |
| 3996 | Even Number of Knight Moves | `3996-even-number-of-knight-moves` |
| 3974 | Maximum Total Sum of K Selected Elements | `3974-maximum-total-sum-of-k-selected-elements` |



## 上一批新增题目（10）

| 题号 | 题目 | 目录 |
|---|---|---|
| 1773 | Count Items Matching a Rule | `1773-count-items-matching-a-rule` |
| 1441 | Build an Array With Stack Operations | `1441-build-an-array-with-stack-operations` |
| 4048 | Count Values with Equally Spaced Occurrences I | `4048-count-values-with-equally-spaced-occurrences-i` |
| 1408 | String Matching in an Array | `1408-string-matching-in-an-array` |
| 4074 | Maximum Product Pair With Target Sum | `4074-maximum-product-pair-with-target-sum` |
| 989 | Add to Array-Form of Integer | `0989-add-to-array-form-of-integer` |
| 3838 | Weighted Word Mapping | `3838-weighted-word-mapping` |
| 4006 | Count Valid Prefixes | `4006-count-valid-prefixes` |
| 4034 | Minimum Bishop Moves to Reach Target | `4034-minimum-bishop-moves-to-reach-target` |
| 3992 | Rearrange String to Avoid Character Pair | `3992-rearrange-string-to-avoid-character-pair` |



## 上一批新增题目（10）

| 题号 | 题目 | 目录 |
|---|---|---|
| 4056 | Number of Intersecting Interval Pairs I | `4056-number-of-intersecting-interval-pairs-i` |
| 4024 | Nearest Available Drone | `4024-nearest-available-drone` |
| 4065 | Rearrange Array by Removing Distinct Values | `4065-rearrange-array-by-removing-distinct-values` |
| 4061 | Minimum Queen Moves to Reach Target | `4061-minimum-queen-moves-to-reach-target` |
| 4083 | Minimum Deletions to Make Array Sharp | `4083-minimum-deletions-to-make-array-sharp` |
| 4014 | Minimum Total Price After Applying Discounts | `4014-minimum-total-price-after-applying-discounts` |
| 2418 | Sort the People | `2418-sort-the-people` |
| 1200 | Minimum Absolute Difference | `1200-minimum-absolute-difference` |
| 2215 | Find the Difference of Two Arrays | `2215-find-the-difference-of-two-arrays` |
| 4043 | Count Rotations With Exactly K Equal Adjacent Pairs | `4043-count-rotations-with-exactly-k-equal-adjacent-pairs` |



## 上一批新增题目（9）

| 题号 | 题目 | 目录 |
|---|---|---|
| 4078 | Three Fibonacci Sum | `4078-three-fibonacci-sum` |
| 2469 | Convert the Temperature | `2469-convert-the-temperature` |
| 4070 | Minimum Rotations to Dial a Number I | `4070-minimum-rotations-to-dial-a-number-i` |
| 4038 | Count Integers Appearing in a Single Block | `4038-count-integers-appearing-in-a-single-block` |
| 4097 | Minimum Value of Merged Integers | `4097-minimum-value-of-merged-integers` |
| 4020 | Elevator Requests I | `4020-elevator-requests-i` |
| 1491 | Average Salary Excluding the Minimum and Maximum Salary | `1491-average-salary-excluding-the-minimum-and-maximum-salary` |
| 1436 | Destination City | `1436-destination-city` |
| 4010 | Maximize Pair Strength Using GCD | `4010-maximize-pair-strength-using-gcd` |



## 上一批新增题目（14）

| 题号 | 题目 | 目录 |
|---|---|---|
| 830 | Positions of Large Groups | `0830-positions-of-large-groups` |
| 824 | Goat Latin | `0824-goat-latin` |
| 852 | Peak Index in a Mountain Array | `0852-peak-index-in-a-mountain-array` |
| 867 | Transpose Matrix | `0867-transpose-matrix` |
| 921 | Minimum Add to Make Parentheses Valid | `0921-minimum-add-to-make-parentheses-valid` |
| 925 | Long Pressed Name | `0925-long-pressed-name` |
| 929 | Unique Email Addresses | `0929-unique-email-addresses` |
| 973 | K Closest Points to Origin | `0973-k-closest-points-to-origin` |
| 985 | Sum of Even Numbers After Queries | `0985-sum-of-even-numbers-after-queries` |
| 1002 | Find Common Characters | `1002-find-common-characters` |
| 1037 | Valid Boomerang | `1037-valid-boomerang` |
| 1184 | Distance Between Bus Stops | `1184-distance-between-bus-stops` |
| 1196 | How Many Apples Can You Put into the Basket | `1196-how-many-apples-can-you-put-into-the-basket` |
| 1282 | Group the People Given the Group Size They Belong To | `1282-group-the-people-given-the-group-size-they-belong-to` |


## 上一批新增题目（51）

| 题号 | 题目 | 目录 |
|---|---|---|| 3823 | Reverse Letters Then Special Characters in a String | `3823-reverse-letters-then-special-characters-in-a-string` |
| 3824 | Minimum K to Reduce Array Within Limit | `3824-minimum-k-to-reduce-array-within-limit` |
| 3827 | Count Monobit Integers | `3827-count-monobit-integers` |
| 3833 | Count Dominant Indices | `3833-count-dominant-indices` |
| 3834 | Merge Adjacent Equal Elements | `3834-merge-adjacent-equal-elements` |
| 3842 | Toggle Light Bulbs | `3842-toggle-light-bulbs` |
| 3843 | First Element with Unique Frequency | `3843-first-element-with-unique-frequency` |
| 3847 | Find the Score Difference in a Game | `3847-find-the-score-difference-in-a-game` |
| 3852 | Smallest Pair With Different Frequencies | `3852-smallest-pair-with-different-frequencies` |
| 3856 | Trim Trailing Vowels | `3856-trim-trailing-vowels` |
| 3861 | Minimum Capacity Box | `3861-minimum-capacity-box` |
| 3866 | First Unique Even Element | `3866-first-unique-even-element` |
| 3867 | Sum of GCD of Formed Pairs | `3867-sum-of-gcd-of-formed-pairs` |
| 3870 | Count Commas in Range | `3870-count-commas-in-range` |
| 3871 | Count Commas in Range II | `3871-count-commas-in-range-ii` |
| 3880 | Minimum Absolute Difference Between Two Values | `3880-minimum-absolute-difference-between-two-values` |
| 3884 | First Matching Character From Both Ends | `3884-first-matching-character-from-both-ends` |
| 3889 | Mirror Frequency Distance | `3889-mirror-frequency-distance` |
| 3890 | Integers With Multiple Sum of Two Cubes | `3890-integers-with-multiple-sum-of-two-cubes` |
| 3894 | Traffic Signal Color | `3894-traffic-signal-color` |
| 3895 | Count Digit Appearances | `3895-count-digit-appearances` |
| 3896 | Minimum Operations to Transform Array into Alternating Prime | `3896-minimum-operations-to-transform-array-into-alternating-prime` |
| 3898 | Find the Degree of Each Vertex | `3898-find-the-degree-of-each-vertex` |
| 3903 | Smallest Stable Index I | `3903-smallest-stable-index-i` |
| 3904 | Smallest Stable Index II | `3904-smallest-stable-index-ii` |
| 3908 | Valid Digit Number | `3908-valid-digit-number` |
| 3909 | Compare Sums of Bitonic Parts | `3909-compare-sums-of-bitonic-parts` |
| 3912 | Valid Elements in an Array | `3912-valid-elements-in-an-array` |
| 3913 | Sort Vowels by Frequency | `3913-sort-vowels-by-frequency` |
| 3917 | Count Indices With Opposite Parity | `3917-count-indices-with-opposite-parity` |
| 3918 | Sum of Primes Between Number and Its Reverse | `3918-sum-of-primes-between-number-and-its-reverse` |
| 3921 | Score Validator | `3921-score-validator` |
| 3925 | Concatenate Array With Reverse | `3925-concatenate-array-with-reverse` |
| 3927 | Minimize Array Sum Using Divisible Replacements | `3927-minimize-array-sum-using-divisible-replacements` |
| 3931 | Check Adjacent Digit Differences | `3931-check-adjacent-digit-differences` |
| 3932 | Count K-th Roots in a Range | `3932-count-k-th-roots-in-a-range` |
| 3936 | Minimum Swaps to Move Zeros to End | `3936-minimum-swaps-to-move-zeros-to-end` |
| 3937 | Minimum Operations to Make Array Modulo Alternating I | `3937-minimum-operations-to-make-array-modulo-alternating-i` |
| 3940 | Limit Occurrences in Sorted Array | `3940-limit-occurrences-in-sorted-array` |
| 3941 | Password Strength | `3941-password-strength` |
| 3945 | Digit Frequency Score | `3945-digit-frequency-score` |
| 3950 | Exactly One Consecutive Set Bits Pair | `3950-exactly-one-consecutive-set-bits-pair` |
| 3954 | Sum of Compatible Numbers in Range I | `3954-sum-of-compatible-numbers-in-range-i` |
| 3959 | Check Good Integer | `3959-check-good-integer` |
| 3978 | Unique Middle Element | `3978-unique-middle-element` |
| 3982 | Sum of Integers with Maximum Digit Range | `3982-sum-of-integers-with-maximum-digit-range` |
| 3986 | Number of Elapsed Seconds Between Two Times | `3986-number-of-elapsed-seconds-between-two-times` |
| 4000 | Largest Integer With Given Digit Sum | `4000-largest-integer-with-given-digit-sum` |
| 4030 | Check ASCII Palindromic | `4030-check-ascii-palindromic` |
| 4088 | Difference Between Peaks and Valleys | `4088-difference-between-peaks-and-valleys` |
| 4092 | Binary Digit Score | `4092-binary-digit-score` |











