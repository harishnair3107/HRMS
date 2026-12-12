

package dto;

public class AdminBankDTO {
    private int bankDetailId;
    private int userId;
    private String bankName;
    private String accountNumber;
    private String ifscCode;
    private String branchName;

    public int getBankDetailId() { return bankDetailId; }
    public void setBankDetailId(int bankDetailId) { this.bankDetailId = bankDetailId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getBankName() { return bankName; }
    public void setBankName(String bankName) { this.bankName = bankName; }

    public String getAccountNumber() { return accountNumber; }
    public void setAccountNumber(String accountNumber) { this.accountNumber = accountNumber; }

    public String getIfscCode() { return ifscCode; }
    public void setIfscCode(String ifscCode) { this.ifscCode = ifscCode; }

    public String getBranchName() { return branchName; }
    public void setBranchName(String branchName) { this.branchName = branchName; }
}
