// Contains Duplicate (LeetCode 217) - leetcode.com/problems/contains-duplicate
// Approach: keep a set of numbers seen so far. If the current number is already in the set, return true. Otherwise add it.
// Time: O(n), Space: O(n)


class Solution {
    func containsDuplicate(_ nums: [Int]) -> Bool {
        //ANOTHER LOGIC FOR MEMORY TIME!!!!!!
        // var seen = Set(nums);
        // return nums.count > seen.count

        var seen = Set<Int>();
        for num in nums {
            if seen.contains(num) {
                return true;
            }
            seen.insert(num);
        }
        return false;
    }
}
