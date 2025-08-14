module MyModule::CryptoTipping {

    use aptos_framework::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;

    /// Store total tips received by a user
    struct TipBalance has store, key {
        total_tips: u64,
    }

    /// Register a user for receiving tips
    public fun register_user(user: &signer) {
        move_to(user, TipBalance { total_tips: 0 });
    }

    /// Send a tip to another user
    public fun send_tip(sender: &signer, receiver: address, amount: u64) acquires TipBalance {
        let receiver_balance = borrow_global_mut<TipBalance>(receiver);

        // Transfer AptosCoin from sender to receiver
        let tip = coin::withdraw<AptosCoin>(sender, amount);
        coin::deposit<AptosCoin>(receiver, tip);

        // Update total tips received
        receiver_balance.total_tips = receiver_balance.total_tips + amount;
    }
}
