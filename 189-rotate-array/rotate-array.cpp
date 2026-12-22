class Solution {
public:
    void rotate(vector<int>& nums, int k) {
        k = k%nums.size();
        int a = nums.size()-k-1;
        for (int i=0; i<a; i++){
            if (a<i){
                break;
            } else{
                swap (nums[i], nums[a]);
            }
            a--;
        }
        for (int i=nums.size()-k, j=nums.size()-1; i<j; i++, j--){
            swap(nums[i], nums[j]);
        }
        for (int i=0, j=nums.size()-1; i<j; i++, j--){
            swap(nums[i], nums[j]);
        }
        for (int i=0; i<nums.size(); i++){
            nums[i];
        }
    
    }
};