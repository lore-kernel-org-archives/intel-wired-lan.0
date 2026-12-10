Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B027F606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 03:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VKrxuNgt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7Yjdxw/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8437381F19;
	Thu, 10 Dec 2026 03:57:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eU-ZNwPjQNFx; Thu, 10 Dec 2026 03:57:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 313F981F1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796875032;
	b=WPZaEymYtLoRBDwGcx6N3UOFgwN/fkkD0EAmGU67D4KJ1uEHII1s5WTPAQFEIw99pzvp
	 4OAldEu2Yy7+6xYoeYXOkFko8P+XQTlg8bhUpLgCaW4zEjeBnCnw6BGqIl5+ADMA7lf8e
	 jZz2AnoZeYjqjegtn9eeAF4v76tzNvzbyncKXLpBBaowtJjwd4WRMCGph+zJGbqHnf2cl
	 I7q1QKyWyoJSaLfiH3WfuYcZN/fk7LutuLrAvQ3YMEjHg++OlDA5ysynJVtOYxzjM2Y31
	 4stcpQrYaHcPUQ3MEtHqLr5t50P0EOj4RbBOR4sT0eK+8t5pDins0SSXgWeMahS2dKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796875032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=y1SWrDUdBfOBX6M/NlLftefVDtr7WbUpqkxDLoZR9t0=;
	b=fUJEhn2Jp+JJZB9sEgAEVZGDUs/p+EUAeRyQzYZtypaPDWy16qAiDmPmbop+Hf+2Njwt
	 2cNtc8BYfmoA/Xl27hf7RPAQnjqH95tMfTLZ/W+Flve4PY6Gd8wukkL9EYZ/MsQEJwgFe
	 DWlv27YQjUGqtTbWi8xMhpx72Hkf1pILG5/YyLNSClk8DAvXh2NuffQ1wZpoq33HY2Iax
	 YnhAg7kUvXA11z3dpbXLikKrhytFnZTItV5pireSV1sj6iJ8Wcv/J7xmI4+CRU/77fAxr
	 67sKWDmwTZrRCbVylvyh2bz76Ed3chjOQp42AktMHZnm+hcBU47jkPyiA/BY0kbaolw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C7Yjdxw/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796875032;
	bh=y1SWrDUdBfOBX6M/NlLftefVDtr7WbUpqkxDLoZR9t0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VKrxuNgtyxnp6DnQNNKLEs/h59T+8U1/CeDxao+xqz3xD++PlKS35PKyf6KMCxQIW
	 z9q1uWaqvGcHqpVq2RgrzNKYK5Vr/29z3diJMnuZGnLe2uGv3VmO0BmBAwYlF4iesA
	 TAkk1AinGqKitm3zuJ7TNPdqw8o/71uyaCseZOcY+4MZQ0bwV9m0/UMnr3YqBdeppb
	 vDoTD6cxriI/TAIWa5UXET/y33Vto13YWZerUvFnMhE35xRHbYleJH6T9jClVjBV/N
	 CSy+dq78NOzVCtlsuT/1In6DsLV4HtG9xj8FUAwuVWvBlu53CKQU0072/w2tMCyJtE
	 75rLrRElD+dYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 313F981F1A;
	Thu, 10 Dec 2026 03:57:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B3F4A317
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:57:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A1AC481F1C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:57:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0goqFoOoHmNI for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 03:57:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 069DA81F19
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=C7Yjdxw/
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 069DA81F19
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:57:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4D3746023C;
 Thu, 10 Dec 2026 03:57:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748D11F0092B;
 Thu, 10 Dec 2026 03:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796875027;
 bh=y1SWrDUdBfOBX6M/NlLftefVDtr7WbUpqkxDLoZR9t0=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=C7Yjdxw/JDcXV1m35VCB83UnGwkyl0xrsZ5gde+XDV7eLwEEDH0c/Hn1dUN8OodUx
 WFAPEKwR24AgWf+rsaQFjM51ltZryMS8WqWll8ZwSVcCF6jsAYxkBu0jaYxXP3Xv+A
 jIkBH0yCVJxaNdvYSPrLl/2q7WeNUnee+RB7xMB2WTiIYrDFT24fdMkfnJFuLxCrqc
 eBHi6vGBks+0hkMSj4YAAWjZH4qcSDP6i4VmFKjJSJtRN/6H+zqeniUm64TJjulO6g
 /SL9BOz8Hrsw2WdkqRxIChZAGJlW5XKPu4qJ4//RwYHlNfpJxgtkyU6lpYol+A9pBi
 KQGoIEM8BLRmA==
Subject: Re: [PATCH net v2] iavf: restore queues after failed VF reset
From: netdev-bot+sashiko@kernel.org
To: cldlss@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Thu, 10 Dec 2026 03:57:06 +0000
Message-ID: <179687502603.3148.7255382222846048902@kernel.org>
In-Reply-To: <179655097810.61544.14647861531102693295.iavf-v2@gmail.com>
References: <179655097810.61544.14647861531102693295.iavf-v2@gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (5) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] iavf: rearming acked MAC filters in iavf_reinit_mac_filters()
  hits PF limit
- [Medium] iavf: iavf_finish_config() starts queues with config AQ flags
  pending
- [Low] The new trigger in iavf_watchdog_step() has no backoff, no
  attempt limit and no rate limiting.

Pre-existing issues:
- [Medium] The reset error path in iavf_reset_step()
  (drivers/net/ethernet/intel/iavf/iavf_main.c) still frees the traffic…
- [Medium] The automatic recovery restores only queues and the
  primary/UC/MC MAC filters.
- [Medium] iavf registers iavf_set_rx_mode() as ndo_set_rx_mode_async.
- [Medium] iavf_reset_step() leaks DMA descriptor memory when it fails
  after allocating rings.
- [Medium] Every recovery through iavf_disable_vf() -> watchdog
  COMM_FAILED -> STARTUP -> iavf_init_config_adapter() leaks the RSS…
- [Low] iavf_request_traffic_irqs() skips unused q_vectors (no tx or rx
  ring), and this patch adds the same skip to its unwind.

--

iavf: restore queues after failed VF reset

This patch moves the ndo_open queue-start sequence into
iavf_start_queues(). iavf_finish_config() now calls it when a registered
VF reaches __IAVF_DOWN while the netdev still has IFF_UP set. It also adds
iavf_reinit_mac_filters() to reconcile the primary and UC/MC filters, adds
a watchdog retry for idle DOWN interfaces, and serializes the resume reset
with finish-config.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..47be929c019fe 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -558,6 +559,9 @@ iavf_request_traffic_irqs(struct iavf_adapter *adapter, char *basename)
>  free_queue_irqs:
>  	while (vector) {
>  		vector--;
> +		if (!adapter->q_vectors[vector].tx.ring &&
> +		    !adapter->q_vectors[vector].rx.ring)
> +			continue;
>  		irq_num = adapter->msix_entries[vector + NONQ_VECS].vector;
>  		free_irq(irq_num, &adapter->q_vectors[vector]);
>  	}

[Severity: Low]
This isn't a bug introduced by this patch, but this unwind now skips
unused q_vectors, while iavf_free_traffic_irqs() still frees every vector
without that check:

iavf_free_traffic_irqs() {
	...
	for (vector = 0; vector < q_vectors; vector++) {
		q_vector = &adapter->q_vectors[vector];
		netif_napi_set_irq_locked(&q_vector->napi, -1);
		irq_num = adapter->msix_entries[vector + NONQ_VECS].vector;
		free_irq(irq_num, q_vector);
	}
}

iavf_set_interrupt_capability() caps v_budget, and
iavf_map_rings_to_vectors() assigns rings round-robin. Together they seem
to give every vector a ring today, so this looks latent. If an unused
vector ever existed, the normal close or reset teardown would call
free_irq() on an IRQ that was never requested.

Should the request side and the free side agree on which vectors were
requested?

> @@ -1311,6 +1315,74 @@ static void iavf_clear_mac_filters(struct iavf_adapter *adapter)
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
>  }
>  
> +/* Reconcile the current address set without losing pending PF updates. */
> +static int iavf_reinit_mac_filters(struct iavf_adapter *adapter)
> +{

[Severity: Medium]
This is a pre-existing issue, but the automatic recovery rebuilds only the
primary and UC/MC MAC filters. Before the watchdog reinitializes the VF,
iavf_disable_vf() deletes the VLAN and cloud filter state:

iavf_disable_vf() {
	...
	list_for_each_entry_safe(fv, fvtmp, &adapter->vlan_filter_list, list) {
		list_del(&fv->list);
		kfree(fv);
	}
	adapter->num_vlan_filters = 0;
	...
	list_for_each_entry_safe(cf, cftmp, &adapter->cloud_filter_list, list) {
		list_del(&cf->list);
		kfree(cf);
		adapter->num_cloud_filters--;
	}
	...
}

iavf_init_config_adapter() then resets the ring sizes:

	adapter->tx_desc_count = IAVF_DEFAULT_TXD;
	adapter->rx_desc_count = IAVF_DEFAULT_RXD;

Neither iavf_reinit_mac_filters() nor iavf_start_queues() restores this
state. After recovery, VLAN subinterfaces and ADQ cloud filters stop
working. The ring size set with ethtool -G in the reproduction also goes
back to the default. The earlier manual down/up recovery lost the same
state.

Is it intended that carrier comes back with this configuration missing?

> +
> +	netdev_assert_locked(netdev);

[ ... ]

> +	if (!iavf_add_filter(adapter, adapter->hw.mac.addr)) {
> +		err = -ENOMEM;
> +		goto out;
> +	}
> +	err = __hw_addr_sync_dev(&netdev->uc, netdev, iavf_addr_sync,
> +				 iavf_addr_unsync);
> +	if (err)
> +		goto out;
> +	err = __hw_addr_sync_dev(&netdev->mc, netdev, iavf_addr_sync,
> +				 iavf_addr_unsync);

[Severity: Medium]
This isn't a bug introduced by this patch, but this new site treats a
failed sync as fatal. The existing ndo_set_rx_mode_async handler ignores
the same error:

iavf_set_rx_mode() {
	...
	__hw_addr_sync_dev(uc, netdev, iavf_addr_sync, iavf_addr_unsync);
	__hw_addr_sync_dev(mc, netdev, iavf_addr_sync, iavf_addr_unsync);
	...
	return 0;
}

netif_rx_mode_run() in net/core/dev_addr_lists.c calls
netif_rx_mode_schedule_retry() only when ndo_set_rx_mode_async returns
non-zero. If iavf_addr_sync() fails with -ENOMEM from the GFP_ATOMIC
allocation in iavf_add_filter(), the address stays unsynced until the
address lists change again.

Should iavf_set_rx_mode() return the __hw_addr_sync_dev() errors so the
core retry runs, and so both sync sites handle this failure the same way?

[ ... ]

> @@ -2027,33 +2101,45 @@ static void iavf_finish_config(struct work_struct *work)

[ ... ]

> +		} else if ((netdev->flags & IFF_UP) && netif_device_present(netdev) &&
> +			   adapter->current_op == VIRTCHNL_OP_UNKNOWN &&
> +			   !(adapter->flags & (IAVF_FLAG_PF_COMMS_FAILED |
> +					       IAVF_FLAG_RESET_PENDING |
> +					       IAVF_FLAG_RESET_NEEDED)) &&
> +			   !test_bit(__IAVF_IN_REMOVE_TASK, &adapter->crit_section)) {
> +			/* The netdev kept IFF_UP while the VF was down. */
> +			adapter->flags |= IAVF_FLAG_QUEUES_DISABLED;
> +			err = iavf_start_queues(adapter, true);
> +			if (err)
> +				netdev_err(netdev, "Failed to restart queues after VF reinitialization: %d\n",
> +					   err);
>  		}

[Severity: Medium]
The recovery branch checks current_op and the reset and comms flags.
It does not check whether IAVF_FLAG_AQ_GET_CONFIG or
IAVF_FLAG_AQ_EXTENDED_CAPS is still pending in aq_required. Can
finish_config start the queues before the post-reset configuration has
been negotiated?

There seem to be two ways to get here.

If iavf_reset_step() runs while the adapter is __IAVF_DOWN and the
netdev still has IFF_UP, running is false. With
IAVF_FLAG_REINIT_MSIX_NEEDED or IAVF_FLAG_REINIT_ITR_NEEDED set,
iavf_reinit_interrupt_scheme() reaches iavf_set_interrupt_capability(),
which queues finish_config. iavf_reset_step() then sets GET_CONFIG,
MAP_VECTORS and the extended caps flags. It also deletes the primary
MAC filter because VIRTCHNL_OP_GET_VF_RESOURCES is expected to re-add
it. It clears IAVF_FLAG_RESET_PENDING and current_op and returns to
__IAVF_DOWN.

Once the netdev lock is released, finish_config can run before the
watchdog sends GET_CONFIG. iavf_reinit_mac_filters() and the
iavf_add_filter() call in iavf_start_queues() then re-add the old
hw.mac.addr. Suppose the PF has changed the MAC. The GET_VF_RESOURCES
completion in iavf_virtchnl_completion() adds a filter for the new
address. It then rewrites the stale entry to the same new address
because was_mac_changed is true. mac_filter_list ends up with two
primary entries for one MAC. The existing running path in
iavf_reset_step() does not re-add hw.mac.addr before GET_VF_RESOURCES
completes, so this is specific to the new branch.

The second way does not need the REINIT flags. The GET_VF_RESOURCES or
GET_OFFLOAD_VLAN_V2_CAPS completion calls iavf_schedule_finish_config()
and clears current_op while IAVF_FLAG_AQ_GET_SUPPORTED_RXDIDS and
IAVF_FLAG_AQ_GET_PTP_CAPS are still set. finish_config then calls
iavf_configure(), and iavf_configure_rx() picks adapter->rxdid and
rx_rings[i].rxdid through iavf_select_rx_desc_format(). That choice
uses the old supp_rxdids and ptp.hw_caps. Nothing reruns
iavf_configure_rx() when those messages complete. As a result,
iavf_configure_queues() sends the new PTP Rx timestamp setting with
the old rxdid, and iavf_clean_rx_irq() parses descriptors in the old
format.

Should the recovery branch also require GET_CONFIG and the extended
caps flags to be clear? The new watchdog retry in iavf_watchdog_step()
would then schedule finish_config again once negotiation is done.

[Severity: Medium]
This is a pre-existing issue, but each recovery cycle that reaches this
point seems to leak the RSS buffers. The path is:

iavf_disable_vf() -> watchdog __IAVF_COMM_FAILED -> __IAVF_STARTUP ->
iavf_init_config_adapter()

iavf_init_config_adapter() overwrites the old pointers:

	adapter->rss_key = kzalloc(adapter->rss_key_size, GFP_KERNEL);
	adapter->rss_lut = kzalloc(adapter->rss_lut_size, GFP_KERNEL);

iavf_disable_vf() never calls iavf_free_rss(). It is called only from the
register_netdevice() failure path in iavf_finish_config(), the
iavf_init_config_adapter() err_mem path and iavf_remove().

Does this leak rss_key and rss_lut on every disable/reinit cycle?

[ ... ]

> @@ -2974,6 +3060,11 @@ static int iavf_watchdog_step(struct iavf_adapter *adapter)
>  	case __IAVF_RESETTING:
>  		return 2000;
>  	case __IAVF_DOWN:
> +		/* Retry recovery, including a restart skipped before resume attach. */
> +		if (netif_running(adapter->netdev) && !adapter->current_op &&
> +		    !adapter->aq_required)
> +			iavf_schedule_finish_config(adapter);
> +		fallthrough;

[Severity: Low]
Is there any limit or backoff on this retry? Once aq_required drains, the
watchdog returns 2000. finish_config is then queued about every 2 seconds
for as long as the interface is DOWN with IFF_UP set.

iavf_finish_config() takes rtnl_lock() and the netdev lock and resets the
real queue counts before it checks IFF_UP, netif_device_present() or the
reset/comms flags.

iavf_start_queues(adapter, true) can keep failing, for example on repeated
ring allocation or request_irq() failures, or on GFP_ATOMIC failures in
iavf_add_filter(). In that case each attempt:

- sets add = true and add_handled = false on every kept filter in
  iavf_reinit_mac_filters() and re-arms IAVF_FLAG_AQ_ADD_MAC_FILTER and
  IAVF_FLAG_AQ_DEL_MAC_FILTER, so the full MAC set is replayed to the PF
- allocates the Tx/Rx descriptor rings and requests the traffic IRQs,
  then frees them again, all under RTNL
- prints the netdev_err() in iavf_finish_config() without rate limiting,
  along with the dev_err()/dev_info() lines from the helpers

adapter->wq is ordered, so a finish_config item waiting on RTNL also
delays the watchdog, adminq_task and reset_task queued behind it.

Could this retry be bounded or slowed down, similar to the IAVF_AQ_MAX_ERR
handling in __IAVF_INIT_FAILED, with the error message rate limited? The
commit message says the watchdog is used to retry, but it does not say
that the retry is unbounded.

[ ... ]

> @@ -4518,7 +4589,7 @@ static int iavf_open(struct net_device *netdev)
>  	/* clear any pending interrupts, may auto mask */
>  	err = iavf_request_traffic_irqs(adapter, netdev->name);
>  	if (err)
> -		goto err_req_irq;
> +		goto err_setup_rx;
>  
>  	spin_lock_bh(&adapter->mac_vlan_list_lock);
>  	iavf_add_filter(adapter, adapter->hw.mac.addr);
> @@ -4534,9 +4605,6 @@ static int iavf_open(struct net_device *netdev)
>  
>  	return 0;
>  
> -err_req_irq:
> -	iavf_down(adapter);
> -	iavf_free_traffic_irqs(adapter);
>  err_setup_rx:
>  	iavf_free_all_rx_resources(adapter);
>  err_setup_tx:

[Severity: Medium]
This isn't a bug introduced by this patch, but the same double free still
exists in iavf_reset_step(). When the adapter was running and
IAVF_FLAG_REINIT_MSIX_NEEDED or IAVF_FLAG_REINIT_ITR_NEEDED is set,
iavf_reinit_interrupt_scheme() has already freed the traffic IRQs:

	if (running)
		iavf_free_traffic_irqs(adapter);

Several later failures then jump to reset_err:

- iavf_request_misc_irq() inside the reinit
- iavf_init_rss()
- iavf_setup_all_tx_resources()
- iavf_setup_all_rx_resources()
- iavf_request_traffic_irqs(), which has already unwound its own partial
  requests

The reset_err path is:

reset_err:
	if (running) {
		set_bit(__IAVF_VSI_DOWN, adapter->vsi.state);
		iavf_free_traffic_irqs(adapter);
	}
	iavf_disable_vf(adapter);

Doesn't iavf_free_traffic_irqs() then call free_irq() on every q_vector a
second time, with a "Trying to free already-free IRQ" warning for each
vector?

If iavf_request_misc_irq() fails inside the reinit, it also calls
free_irq() on the misc vector it failed to request, and iavf_disable_vf()
then frees that vector again.

[Severity: Medium]
This is a pre-existing issue, but the reset_err path in iavf_reset_step()
also appears to leak ring descriptor memory. Suppose running is true,
iavf_setup_all_tx_resources() succeeds, and then
iavf_setup_all_rx_resources() or iavf_request_traffic_irqs() fails.
reset_err then calls iavf_disable_vf() while the state is still
__IAVF_RESETTING. iavf_disable_vf() frees the rings only when the state
is __IAVF_RUNNING:

	if (adapter->state == __IAVF_RUNNING) {
		...
		iavf_free_all_tx_resources(adapter);
		iavf_free_all_rx_resources(adapter);
	}

It then reaches iavf_free_interrupt_scheme() -> iavf_free_queues(), which
calls kfree() on adapter->tx_rings and adapter->rx_rings without freeing
each ring's descriptor DMA memory or buffer arrays. When one ring fails
partway through, the rings the setup helpers already allocated are not
freed on this path either.

Does this leak the coherent DMA descriptor memory each time this failure
happens?

[ ... ]

> @@ -1311,6 +1315,74 @@ static void iavf_clear_mac_filters(struct iavf_adapter *adapter)
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
>  }
>  
> +/* Reconcile the current address set without losing pending PF updates. */
> +static int iavf_reinit_mac_filters(struct iavf_adapter *adapter)
> +{
> +	struct net_device *netdev = adapter->netdev;
> +	struct iavf_mac_filter *f, *ftmp;
> +	struct netdev_hw_addr *ha;
> +	int err;
> +
> +	netdev_assert_locked(netdev);
> +
> +	netif_addr_lock_bh(netdev);
> +	spin_lock_bh(&adapter->mac_vlan_list_lock);
> +	__dev_uc_unsync(netdev, NULL);
> +	__dev_mc_unsync(netdev, NULL);
> +
> +	/* Classify existing entries before any allocation can fail. */
> +	list_for_each_entry(f, &adapter->mac_filter_list, list)
> +		f->remove = !ether_addr_equal(f->macaddr, adapter->hw.mac.addr);
> +	netdev_for_each_uc_addr(ha, netdev) {
> +		f = iavf_find_filter(adapter, ha->addr);
> +		if (f)
> +			f->remove = false;
> +	}
> +	netdev_for_each_mc_addr(ha, netdev) {
> +		f = iavf_find_filter(adapter, ha->addr);
> +		if (f)
> +			f->remove = false;
> +	}
> +	list_for_each_entry_safe(f, ftmp, &adapter->mac_filter_list, list) {
> +		if (!f->remove) {
> +			/* A previous ADD may have failed before reaching the PF. */
> +			f->add = true;
> +			f->add_handled = false;
> +		} else if (f->add && f->is_new_mac && !f->add_handled) {
> +			/* This stale address was never submitted to the PF. */
> +			list_del(&f->list);
> +			kfree(f);
> +		} else {
> +			/* Keep the DEL record, but do not replay a stale ADD. */
> +			f->add = false;
> +		}
> +	}
> +
> +	if (!iavf_add_filter(adapter, adapter->hw.mac.addr)) {
> +		err = -ENOMEM;
> +		goto out;
> +	}
> +	err = __hw_addr_sync_dev(&netdev->uc, netdev, iavf_addr_sync,
> +				 iavf_addr_unsync);
> +	if (err)
> +		goto out;
> +	err = __hw_addr_sync_dev(&netdev->mc, netdev, iavf_addr_sync,
> +				 iavf_addr_unsync);
> +
> +out:
> +	/* Communication failure may have cleared the pending AQ requests. */
> +	list_for_each_entry(f, &adapter->mac_filter_list, list) {
> +		if (f->add)
> +			adapter->aq_required |= IAVF_FLAG_AQ_ADD_MAC_FILTER;
> +		if (f->remove)
> +			adapter->aq_required |= IAVF_FLAG_AQ_DEL_MAC_FILTER;
> +	}
> +	spin_unlock_bh(&adapter->mac_vlan_list_lock);
> +	netif_addr_unlock_bh(netdev);
> +
> +	return err;
> +}
> +
>  /**
>   * iavf_clear_cloud_filters - Remove cloud filters not sent to PF yet and
>   * mark other to be removed.

[Severity: Medium]
Does this replay filters the PF has already acknowledged? Every entry
that survives the classification gets add = true and add_handled =
false. That includes entries where iavf_mac_add_ok() has already set
add_handled and cleared is_new_mac.

This matters when iavf_start_queues() fails after this point, for
example on ring allocation or request_irq(). The watchdog then
processes IAVF_FLAG_AQ_ADD_MAC_FILTER while the adapter stays in
__IAVF_DOWN, and the PF installs and acknowledges the filters. The
next finish_config retry re-arms all of them again, together with any
newly synced UC/MC addresses.

On an untrusted ice VF, ice_vc_handle_mac_addr_msg() checks the limit
before it skips addresses that are already installed:

	if (set && !ice_is_vf_trusted(vf) &&
	    (vf->num_mac + al->num_elements) > ICE_MAX_MACADDR_PER_VF) {
		...
		v_ret = VIRTCHNL_STATUS_ERR_PARAM;
		goto handle_mac_exit;
	}

ICE_MAX_MACADDR_PER_VF is 18, so with ten or more filters the PF
rejects the whole replayed batch. iavf_mac_add_reject() then frees
every filter that still has is_new_mac set:

	if (f->is_new_mac) {
		list_del(&f->list);
		kfree(f);
	}

The netdev uc/mc entries for those addresses remain synced, so nothing
adds them back until the address lists change again.

Would it be enough to re-arm only entries the PF has not acknowledged,
that is f->add || !f->add_handled? That still covers the case the
comment describes, where iavf_send_pf_msg() failed locally after add
was cleared but before add_handled was set.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179655097810.61544.14647861531102693295.iavf-v2%40gmail.com
