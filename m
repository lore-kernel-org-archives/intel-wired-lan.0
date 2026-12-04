Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E41606A33D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 08:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HPj9RGDg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYLk+B8b
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D006740DC3;
	Fri,  4 Dec 2026 08:47:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qh2RwJTIniGZ; Fri,  4 Dec 2026 08:47:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 81F0D40B9C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796374035;
	b=kBl9BoZvnlo1LsuVPIrFOm2lbcxxS8K1VfcjWZbjjD95jaRYD3t0Kf98meUJM54ZFdus
	 J7mbiDaTtpmVeqsBK6slY7yF9INQu2T8KFFa7HYIvirWZlfic0uC6tXW0O+Ihjy9yI7iV
	 6VdepfZGmp7V47L98tjpUDDlQD8d1/V6FeVexEGEVQwl8lU1xKof9LIzFCqlyWWqAv83w
	 x0hhX1yS6H7UemU13wJzBK6/uBSZN/2cp48ptC8p9prv1rD0Fx2gQzxQH3MrnD6TZZ7oI
	 lUkl6yJd2dx2Jh9cCDdi2FDx+2H1QytGnzjPuKajTWGLCJTaEK8PKUXNPjhceXlz3vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796374035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Xwi0G/VJTaJpVhIDoPpohCK1QvPx1LEnAwH1lIofpFg=;
	b=maVy/Y14S244gaprLNMd6yQyjfANbF5XItYDnQYCPzDITjodgAz1NScofsBiSycdvCBg
	 3K7+gex2/ioygu2CLs48ngnW9NxMIKfjgQP2i7YtweybJ54q8G6FApnM5miBRs9Bjo8/K
	 aatrvjad8jv48wnjt+rYI0x4IwboaaXamM/IRuu7oo6b3yuqiMRhjScXfe1PntuCAqNwi
	 FgdFdeGDXKCH7ZgrSibPmXTBrG8fWH4poA8aYscbqbTcEAcWDHv3NbSVGeGLCDBz3BVKO
	 efX69Ty17la1b5bjtgpX9fJvrEseLdzrJxOLYYueiimTGrwoTsLnNO4n/SMLJJKNTGQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796374035;
	bh=Xwi0G/VJTaJpVhIDoPpohCK1QvPx1LEnAwH1lIofpFg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HPj9RGDg+FO8HGF5LG8FSsJDKGJwrTf8B0C3KJJvUbUwvWyy9kkmZucRhPfx8Kp15
	 7P1iHW8nx2sXfd9mj5Yt3o8wRTYptahm262k9sbnh8Z+LVleRvpk6S/f5FAau+dhnK
	 91sDxn8aZgZNMtJzZ3Ky9O+JpUz36/oD6kD16YF9t8oDHY86Zzvhhsh1GIG26Nqjf+
	 p7+vtp5QjDr3dQxHpXeFbbNjHs6LAsvbn1ddiwknY2eYMZu3vswmEOYESzQG8Ao0h6
	 BhT18IDH/NtHXX9tcIcvb0f3LQNsfFs8KDjpFGeZYzc90+AgPYm+5HEqTRsAFcwTJn
	 P/I8P95K1JZJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 81F0D40B9C;
	Fri,  4 Dec 2026 08:47:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F07C2A8
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 08:47:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 70996857F5
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 08:47:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A2r9SrBdXwK5 for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 08:47:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1DE8B84FCC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fYLk+B8b
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1DE8B84FCC
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 08:47:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C7E38609E4;
 Fri,  4 Dec 2026 08:47:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09B041F000C2;
 Fri,  4 Dec 2026 08:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796374029;
 bh=Xwi0G/VJTaJpVhIDoPpohCK1QvPx1LEnAwH1lIofpFg=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=fYLk+B8bx5ek1RneGeNPVQIIbeOK2OllO6aH+8Uic8CR7terFbwepmBwdKAZhpCl2
 g5z2nYMPrwoys3HD5t3n/8KsIDtjXTf0maHIZU+mMvDe7/kku7jxAu7wgIAQdIBVNu
 2/t5U/a8d8ykvWQbpbjWB1XMzfAbgt7qDgwiymh0m69ip/CCELZXcHRdSHYgSo6Sy0
 fI5TJjBp7s/KHq8QSOAtPoZe/qG04k0BgDVVytgtkqA9A/6MiuITKq8f09naiFXnsr
 oQIJEvB8b/RyrBX6MYwUNlyy9azGuzcBjptQbHIhaSBncIOSZLnTdVCnSa1j9cdk2C
 uoWDtwP946/0Q==
Subject: Re: [PATCH net] iavf: restore queues after failed VF reset
From: netdev-bot+sashiko@kernel.org
To: cldlss@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Fri, 04 Dec 2026 08:47:08 +0000
Message-ID: <179637402858.3146.6755658258482535238@kernel.org>
In-Reply-To: <20261203083936.79920-1-cldlss@gmail.com>
References: <20261203083936.79920-1-cldlss@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 5 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch replays the uc/mc addresses that iavf_disable_vf()
  discards, but not the VLAN filters it frees in the same block.
- [Medium] If iavf_start_queues() fails when called from
  iavf_finish_config(), the error is only logged with netdev_err() and…
- [Medium] iavf_disable_vf() now calls
  netif_addr_lock_bh(adapter->netdev) and walks dev->uc/dev->mc whether…
- [Medium] On resume, the new queue restart can be skipped and never
  retried.
- [Medium] iavf: iavf_add_filter() can miss re-arming MAC filter AQ after
  VF recovery
- [Low] The commit message misdescribes the history it cites.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  iavf_clear_mac_filters(), called from iavf_down(), runs…

--

iavf: restore queues after failed VF reset

This patch moves the queue start sequence out of iavf_open() into a new
iavf_start_queues(). iavf_finish_config() now calls it when a registered
netdev is still IFF_UP but the adapter is in __IAVF_DOWN after a failed
reset. The patch also clears the uc/mc sync state in iavf_disable_vf() so
the addresses can be replayed, and iavf_reset_step() reschedules
finish_config when the netdev is running.

> The 2023 revert removed dev_close() from reset failures while retaining
> the removal of direct IFF_UP updates. Reopening the preserved interface
> after successful reinitialization restores the missing recovery step.

[Severity: Low]
Is this description of the history accurate?

Commit 08f1c147b726 removed the direct IFF_UP clear from iavf_disable_vf()
and added dev_close() on both reset failure paths. The revert d916d273041b
then removed those dev_close() calls and kept the removal of the IFF_UP
update.

So the revert dropped a close. That close cleared IFF_UP and left it to
the administrator to bring the interface up again. As far as I can tell,
the driver never restarted the data path by itself after a VF disabled
event.

Would it be more accurate to call the automatic restart new recovery
behaviour, rather than a missing step being restored? The Fixes tag itself
looks reasonable, since d916d273041b is where IFF_UP started to persist
without queues.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..c235c408f0a5b 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -2027,33 +2030,44 @@ static void iavf_finish_config(struct work_struct *work)

[ ... ]

> +		} else if ((netdev->flags & IFF_UP) && netif_device_present(netdev) &&
> +			   !(adapter->flags & (IAVF_FLAG_PF_COMMS_FAILED |
> +					       IAVF_FLAG_RESET_PENDING |
> +					       IAVF_FLAG_RESET_NEEDED)) &&
> +			   !test_bit(__IAVF_IN_REMOVE_TASK, &adapter->crit_section)) {

[Severity: Medium]
Can this restart be skipped on resume and then never retried?

iavf_resume() queues the reset task before it marks the device present:

iavf_resume() {
    ...
	queue_work(adapter->wq, &adapter->reset_task);

	netif_device_attach(adapter->netdev);
    ...
}

netif_device_attach() takes neither RTNL nor the netdev lock.

Suppose the VF was suspended with the adapter in __IAVF_DOWN and the
netdev IFF_UP. On resume, iavf_reset_step() takes the !running branch, and
the new iavf_schedule_finish_config() call queues finish_config.

If iavf_finish_config() gets the locks before the resume thread reaches
netif_device_attach(), netif_device_present() is false here. In that case
iavf_start_queues() is skipped without any message.

Nothing requeues finish_config after the attach. Would the interface then
stay up with no data queues?

> +			/* The netdev kept IFF_UP while the VF was down. */
> +			adapter->flags |= IAVF_FLAG_QUEUES_DISABLED;
> +			err = iavf_start_queues(adapter);
> +			if (err)
> +				netdev_err(netdev, "Failed to restart queues after VF reinitialization: %d\n",
> +					   err);
>  		}

[Severity: Medium]
What happens if iavf_start_queues() fails here?

It can fail in iavf_setup_all_tx_resources(),
iavf_setup_all_rx_resources() or iavf_request_traffic_irqs(). The unwind
frees the traffic IRQs and the Tx/Rx rings, and the adapter stays in
__IAVF_DOWN. IFF_UP and __LINK_STATE_START stay set, because nothing calls
dev_close().

Nothing tries again after that:

- finish_config is not requeued.
- No reset is scheduled.
- The watchdog does not restart queues in __IAVF_DOWN.

Doesn't that leave the interface up with no traffic until a manual
down/up, which is the state this patch is trying to fix?

The running branch in iavf_reset_step() handles the same allocation
failures by going to reset_err and iavf_disable_vf(), which leads to
another watchdog reinit. Should this path have a similar retry?

[ ... ]

> @@ -3068,7 +3082,11 @@ static void iavf_disable_vf(struct iavf_adapter *adapter)
>  		iavf_free_all_rx_resources(adapter);
>  	}
>  
> +	/* Startup must be able to replay addresses whose VF filters are lost. */
> +	netif_addr_lock_bh(adapter->netdev);

[Severity: Medium]
Can this take addr_list_lock before it has been initialized?

dev->addr_list_lock is only initialized in register_netdevice():

register_netdevice() {
    ...
	spin_lock_init(&dev->addr_list_lock);
	netdev_set_addr_lockdep_class(dev);
    ...
}

iavf_disable_vf() can run before the netdev is registered.

During first probe, iavf_poll_virtchnl_msg() can schedule reset_task on
VIRTCHNL_EVENT_RESET_IMPENDING. iavf_reset_step() then calls
iavf_disable_vf() on the "Reset never finished" path, before the
early-restart check:

iavf_reset_step() {
    ...
	if (i == IAVF_RESET_WAIT_COMPLETE_COUNT) {
		dev_err(&adapter->pdev->dev, "Reset never finished (%x)\n", reg_val);
		iavf_disable_vf(adapter);
		return;
	}

continue_reset:
	/* If we are still early in the state machine, just restart. */
	if (adapter->state <= __IAVF_INIT_FAILED) {
    ...
}

A reset can also reach reset_err after iavf_init_config_adapter() sets
__IAVF_DOWN but before iavf_finish_config() calls register_netdevice().
That path ends up here too.

With CONFIG_DEBUG_SPINLOCK this reports a spinlock with bad magic. With
lockdep it reports "trying to register non-static key".

Should the address lock and the unsync be skipped when netdev->reg_state
is not NETREG_REGISTERED?

>  	spin_lock_bh(&adapter->mac_vlan_list_lock);
> +	__dev_uc_unsync(adapter->netdev, NULL);
> +	__dev_mc_unsync(adapter->netdev, NULL);

[Severity: Medium]
Can the uc/mc addresses that are unsynced here get stuck on
adapter->mac_filter_list without ever being sent to the PF?

After iavf_disable_vf() the netdev keeps IFF_UP and stays present, so
the core rx mode path (netif_rx_mode_run()) can still call
iavf_set_rx_mode() while the watchdog sits in __IAVF_COMM_FAILED.
iavf_set_rx_mode() has no IAVF_FLAG_PF_COMMS_FAILED or state check.
Because the entries in netdev->uc and netdev->mc now have sync_cnt of
0, __hw_addr_sync_dev() calls iavf_addr_sync()->iavf_add_filter() for
each of them. They land on mac_filter_list with f->add set,
IAVF_FLAG_AQ_ADD_MAC_FILTER is set, and the core lists are marked
synced again.

The next watchdog tick in __IAVF_COMM_FAILED then does:

	adapter->aq_required = 0;
	adapter->current_op = VIRTCHNL_OP_UNKNOWN;

This drops IAVF_FLAG_AQ_ADD_MAC_FILTER but leaves the entries pending
on the list. The polled init states up to __IAVF_INIT_CONFIG_ADAPTER do
not set the flag again.

When iavf_finish_config() later calls iavf_start_queues(), the
iavf_add_filter() call for adapter->hw.mac.addr only re-arms the flag
when it creates a new entry. If hw.mac.addr was already pulled in from
netdev->uc, it takes the existing-entry branch:

	} else {
		f->remove = false;
	}

A bridge static FDB, a macsec upper device or PACKET_MR_UNICAST can
put dev_addr into netdev->uc, and iavf_addr_unsync() already
special-cases that.

iavf_configure()->iavf_set_rx_mode() is then a no-op because every
address is already synced, and iavf_up_complete() moves the adapter to
__IAVF_RUNNING with the flag still clear. iavf_add_ether_addrs() is
never called, so the multicast filters, including the IPv6
solicited-node groups needed for neighbour discovery, and any secondary
unicast filters are never programmed on the PF. Traffic for them is
dropped until an unrelated address change sets the flag again or the
interface is cycled down and up.

Before this patch the core lists stayed synced across
iavf_disable_vf(), so only addresses added in that window could hit
this.

Should iavf_add_filter() set IAVF_FLAG_AQ_ADD_MAC_FILTER whenever the
existing entry still has f->add set? Or should iavf_set_rx_mode() avoid
syncing while IAVF_FLAG_PF_COMMS_FAILED is set, so the replay happens
from iavf_start_queues() as intended?

[Severity: High]
This isn't a bug introduced by this patch, but there is a related
locking problem. This hunk takes netif_addr_lock_bh() around
__dev_uc_unsync() and __dev_mc_unsync(). iavf_clear_mac_filters(), called
from iavf_down(), does the same unsync with only mac_vlan_list_lock held:

iavf_clear_mac_filters() {
	spin_lock_bh(&adapter->mac_vlan_list_lock);
	/* clear the sync flag on all filters */
	__dev_uc_unsync(adapter->netdev, NULL);
	__dev_mc_unsync(adapter->netdev, NULL);
    ...
}

Some writers of the address lists hold only addr_list_lock and not RTNL.
One example is this path, reachable by an unprivileged
IPV6_ADD_MEMBERSHIP:

__ipv6_sock_mc_join()->__ipv6_dev_mc_inc()->igmp6_group_added()->
dev_mc_add()

Upper devices can also call dev_uc_sync() or dev_mc_sync() on iavf with
only its address lock held.

Can __hw_addr_unsync_dev() from iavf_down() race with these writers? The
race would be on the netdev_hw_addr list and rbtree, and on the
non-atomic sync_cnt and refcount updates.

Should iavf_clear_mac_filters() also take netif_addr_lock_bh(), like the
new code here?

>  
>  	/* Delete all of the filters */
>  	list_for_each_entry_safe(f, ftmp, &adapter->mac_filter_list, list) {
> @@ -3083,6 +3101,7 @@ static void iavf_disable_vf(struct iavf_adapter *adapter)
>  	adapter->num_vlan_filters = 0;
>  
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
> +	netif_addr_unlock_bh(adapter->netdev);

[Severity: Medium]
The uc/mc addresses are now unsynced so that iavf_configure()->
iavf_set_rx_mode() can replay them. What restores the VLAN filters that
are freed in the same locked section?

iavf_disable_vf() frees every entry on adapter->vlan_filter_list and sets
num_vlan_filters to 0.

In iavf_virtchnl_completion(), the VLAN replay for
VIRTCHNL_OP_GET_VF_RESOURCES and VIRTCHNL_OP_GET_OFFLOAD_VLAN_V2_CAPS only
re-marks entries that are already on that list:

	if (!list_empty(&adapter->vlan_filter_list)) {
		/* re-add all VLAN filters over virtchnl */

Only iavf_add_vlan() creates new entries, and it is reached only from
ndo_vlan_rx_add_vid(). The stack won't call that again for VIDs it already
considers installed.

netdev_update_features() in iavf_finish_config() doesn't push them either,
because NETIF_F_HW_VLAN_CTAG_FILTER doesn't toggle.

Cloud filters on adapter->cloud_filter_list are freed the same way, while
tc still holds them.

After the automatic restart in iavf_finish_config(), the primary MAC, the
uc/mc addresses and the FDIR filters are restored. Would VLAN
sub-interfaces and ADq filters be left with no matching VF filters?

On a PF that enforces VLAN pruning, VLAN traffic would be dropped. On
i40e, the forgotten VIDs would start being dropped once any new VLAN is
added.

Freeing the VLAN list predates this patch, and a manual down/up never
restored it either. The commit message does say that reinitialization can
replay the filters that were discarded.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203083936.79920-1-cldlss%40gmail.com
