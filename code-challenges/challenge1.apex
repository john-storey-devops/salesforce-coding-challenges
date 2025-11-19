public virtual class AccountSelector {
    public virtual Account getAccountById(Id accountId) {
        return [SELECT Id, Name, Rating FROM Account WHERE Id = :accountId];
    }
}

public interface OpportunityDiscountCalculatorIntf {
    Decimal calculateDiscount(Opportunity opp);
}

public class OpportunityDiscountCalculator
    implements OpportunityDiscountCalculatorIntf {

    private AccountSelector accountSelector;

    private OpportunityDiscountCalculator() {
        // Intentionally blank
    }

    private OpportunityDiscountCalculator(AccountSelector accountSelector) {
        this.accountSelector = accountSelector;
    }

    // -------------------------------------------------------------------
    public Decimal calculateDiscount(Opportunity opp) {
        Account account = accountSelector.getAccountById(opp.AccountId);
        if (account.Rating == 'Hot') {
            return 0.2;
        } else {
            return 0.1;
        }
    }
    // -------------------------------------------------------------------

    public static OpportunityDiscountCalculatorIntf newInstance(AccountSelector selector) {
        return new OpportunityDiscountCalculator(selector);
    }
}

@IsTest
private class OpportunityDiscountCalculator_Test {
    // TODO: Write unit tests for the calculateDiscount method.
    //       EXTRA CREDIT, if done without SOQL or DML operations.
}

