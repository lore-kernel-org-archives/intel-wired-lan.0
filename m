Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA35C606A68F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 22:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zzGfDz8/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foi4NaNC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B9EAA60ABA;
	Tue,  8 Dec 2026 22:22:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bCMODymTQY-P; Tue,  8 Dec 2026 22:22:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0BAC60ADE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768565;
	b=kKLv6LdrhLKbTlIfCsZO4bghIouyMP+16sxwARhzN6N11Ooe9yKQEniBzyGgKy1FiugM
	 Lx2AyNEMOjerSKuX/SVUsjBJrjFYktHNrX+UI+fmqC9/vYXIf9PJSmSJUB3C6BNBk6wsy
	 ZtSkpbbOorwFU6o3lXdqnrUK23HmqBVQgcRJXHPYXSZ4iXBkzLQp2GhdgiXH9twZQdMyT
	 KsqQufhlhvOiPLIu3HaNg0NgVsPJnHga9XXTYzjoRzOTJ8psn2m6Rj/L1WZf5T+WtZRHn
	 xK3Fc4UHzyYSaXTJB4Bjv8ZgFn4BbttUPZFuTj80cQv1wlSIybXQdZwD0kQQGJcS9kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768565;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Gyh3dMgpEykx4maVsz+lNZWNJXG/7vV6UqNccqkpmY8=;
	b=PURTN4ealQR8hUERo11JZSyGU/GUWyceuLESOjnT6nBmQy7y1SjGGRyok7+MiJ1BlLZG
	 tIkIYDw+J2xlTEvm+qRyoBDiyju1X4Xwynxhj9ZnoFBc/00Vlqb21ZRDaO35Ejr8hdqs7
	 UoN6Okkmcmmsi3i3L0qFv8fDm596AvNvcmO1Wg7kSo5l4tT/ifyegrdtK+EpB/Jzt79KL
	 3mA6iNv1FXWfeBmw5XzbWkGtTJ8L083QwnkDEJll8FP0RNH6dvMQKObB5xFWaHn/l85WE
	 q30UCpHSRon+3DFiqwGmzmOCBu3jQglZM8BNPeYAzGQRXU7SIc6iGhpmcGfNtajUfKQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796768565;
	bh=Gyh3dMgpEykx4maVsz+lNZWNJXG/7vV6UqNccqkpmY8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zzGfDz8/BGPvY37PPY4jVSdSIzphUQy/dGfGig2v4tGaTn6NQKQl3VGHl5zcQ5WfF
	 rFqWYNKG2QbDHeBVXAHVl7sxvF0Nl4w4yMw5LwgdWz6J/CDNEDsGw1MwqKranMLgIy
	 P5xK+V7BGO/sExmjE9lw7g6Hu4qn8omq0OPWKn7XAa5EcO2wYPemyqj3rz2fFKSfCM
	 kw4gEzhqs6//HLKn0ZTprw0k+wOfpyCPAHunQgG4jpUsGpXlJzQarNsWkYplGTlwu/
	 6ouuY9vI1q0UOWXw9zG2CVK9avWW0ocTXEICi4qiRyCa7n7uB+kCoaUHQyDmJE1MwI
	 YE6JAfm0uCteg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0BAC60ADE;
	Tue,  8 Dec 2026 22:22:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AB35E1C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9C5D08103B
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1HPnyQhLalq9 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 22:22:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 91E3181036
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=foi4NaNC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 91E3181036
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2002140D65;
 Tue,  8 Dec 2026 22:22:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F41F1F00A06;
 Tue,  8 Dec 2026 22:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796768561;
 bh=Gyh3dMgpEykx4maVsz+lNZWNJXG/7vV6UqNccqkpmY8=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=foi4NaNCSdt5/80SvEEiNWUkTRt4KyWC6l2MvZfEPs/l+OSF4QPKtt+gfFNqDjj+O
 088WLxLkhbc4beyawnnw29pm8xMG9EGndepV/4yolbbz9xbymdYYdZ5wtm4MEBFzjU
 C7yrZaX5hNul5/hppHJfifd5aUDSd7tqDrhlec8Beg0m34kSJtXc353WYMVPF6RqjH
 cfTqVfCRNbTKPUz6L7QRbF1lO8i1x+fnE3HeDwMyTzSuXiezwkpzRBJs+6ZmKUoTt/
 unc8RYyAMI2QvaD6adF7RyRW8pzP3EDFV2P/1a6u2ODqFfmkzhxpK6FGjR5huPltv2
 LSiz7hAR5neew==
Subject: Re: [PATCH net v2 03/10] ice: stop the LAN Tx queues when
 ice_vsi_open() fails
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 henry.w.tieman@intel.com, anirudh.venkataramanan@intel.com,
 michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 preethi.banala@intel.com, kiran.patil@intel.com, dan.nowlin@intel.com,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, alexander.nowlin@intel.com, 
 aleksandr.loktionov@intel.com, ivecera@redhat.com
Date: Tue, 08 Dec 2026 22:22:39 +0000
Message-ID: <179676855916.3148.3638883000079068740@kernel.org>
In-Reply-To: <20261207102028.1027184-4-poros@redhat.com>
References: <20261207102028.1027184-4-poros@redhat.com>
X-sashiko-severity: High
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On the ice_up_complete() failure path in ice_vsi_open(), the
  unwind that the commit message relies on never finishes.
- [Medium] The sibling open function ice_vsi_open_ctrl()
  (ice_main.c:7431-7477) still has the defect this patch fixes in…
- [Low] The concern is that the new err_stop_tx unwind in ice_vsi_open()
  (ice_main.c:7540-7543) ignores the return values of…

--

ice: stop the LAN Tx queues when ice_vsi_open() fails

This patch changes the ice_vsi_open() error paths that run after
ice_vsi_cfg_lan(). They now stop the LAN and XDP Tx queues before the ring
memory is freed, so a failed open no longer leaves the queues configured
in the scheduler. The ice_up_complete() failure path now frees the IRQs
and skips the new step, because it relies on ice_down() to stop the
queues.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 5533f5d2a38dc..2857f83fc5ef7 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7501,13 +7501,13 @@ int ice_vsi_open(struct ice_vsi *vsi)
>  
>  	err = ice_vsi_cfg_lan(vsi);
>  	if (err)
> -		goto err_setup_rx;
> +		goto err_stop_tx;
>  
>  	snprintf(int_name, sizeof(int_name) - 1, "%s-%s",
>  		 dev_driver_string(ice_pf_to_dev(pf)), vsi->netdev->name);
>  	err = ice_vsi_req_irq_msix(vsi, int_name);
>  	if (err)
> -		goto err_setup_rx;
> +		goto err_stop_tx;

[Severity: Medium]
Does ice_vsi_open_ctrl() need the same fix? It runs the same
ice_vsi_cfg_lan() -> ice_vsi_req_irq_msix() sequence, and both of its
failure paths still skip stopping the Tx queue:

ice_vsi_open_ctrl() {
    ...
	err = ice_vsi_cfg_lan(vsi);
	if (err)
		goto err_setup_rx;

	snprintf(int_name, sizeof(int_name) - 1, "%s-%s:ctrl",
		 dev_driver_string(dev), dev_name(dev));
	err = ice_vsi_req_irq_msix(vsi, int_name);
	if (err)
		goto err_setup_rx;
    ...
err_up_complete:
	ice_down(vsi);
err_setup_rx:
	ice_vsi_free_rx_rings(vsi);
    ...
}

Its err_up_complete label also does not call ice_vsi_free_irq(), so the
IRQs stay requested and irqs_ready stays set.

If ice_vsi_open_ctrl() fails when called from ice_ena_vsi(), the ctrl VSI
is kept and ICE_VSI_DOWN is still set. The next ice_dis_vsi() then skips
ice_vsi_close(), and the next ice_ena_vsi() calls ice_vsi_cfg_lan() again
on the same Tx queue.

Wouldn't that hit the same "Failed to set LAN Tx queue context" error and
leave Flow Director broken until the driver is reloaded?

ice_up() looks similar:

ice_up() {
	err = ice_vsi_cfg_lan(vsi);
	if (!err)
		err = ice_up_complete(vsi);

	return err;
}

ice_up() is called from ice_down_up(), ice_set_ringparam(),
ice_xdp_setup_prog(), ice_set_loopback() and ice_eswitch_setup_env().

Suppose ice_vsi_cfg_lan() fails after the Tx queues were added, or
ice_up_complete() fails. The Tx queues are not stopped and ICE_VSI_DOWN
stays set. A later ice_stop()->ice_vsi_close() then skips ice_down().
Would the next ice_vsi_open() then fail the way the commit message
describes?

The previous patch in the series ("ice: fix IRQ freeing in
ice_vsi_req_irq_msix() error path") fixed a helper that ice_vsi_open_ctrl()
also uses. So the forced request_irq failure used for testing should reach
ice_vsi_open_ctrl() too. At the end of the series, ice_vsi_open_ctrl() and
ice_up() are still unchanged.

[ ... ]

> @@ -7533,8 +7533,14 @@ int ice_vsi_open(struct ice_vsi *vsi)
>  
>  err_up_complete:
>  	ice_down(vsi);
> +	ice_vsi_free_irq(vsi);
> +	goto err_setup_rx;

[Severity: High]
The commit message says:

  The ice_up_complete() failure path already does it through ice_down(),
  so let it skip the new step.

Can ice_down() return on this path? The only failure return in
ice_up_complete() comes before NAPI is enabled:

ice_up_complete() {
    ...
	err = ice_vsi_start_all_rx_rings(vsi);
	if (err)
		return err;

	clear_bit(ICE_VSI_DOWN, vsi->state);
	ice_napi_enable_all(vsi);
    ...
}

ice_down() then gets to ice_napi_disable_all(). That calls napi_disable()
on every q_vector that has a ring:

ice_napi_disable_all() {
    ...
		if (q_vector->rx.rx_ring || q_vector->tx.tx_ring)
			napi_disable(&q_vector->napi);
    ...
}

A NAPI instance that was never enabled still has NAPI_STATE_SCHED and
NAPI_STATE_NPSVC set. They are set by netif_napi_add_config() or left by
an earlier napi_disable(), and only napi_enable() clears them.
napi_disable_locked() waits for those bits to clear:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
		usleep_range(20, 200);
		val = READ_ONCE(n->state);
	}

Wouldn't this loop forever while holding rtnl_lock and the netdev instance
lock? If so, the ice_vsi_free_irq() and goto err_setup_rx added here are
never reached.

The trigger is an Rx queue enable timeout:

ice_up_complete()->ice_vsi_start_all_rx_rings()->...->ice_pf_rxq_wait()
returns -ETIMEDOUT

The ice_down() call on this label was already there before this patch, but
the new unwind now depends on it. Could err_up_complete undo only what was
actually done (stop the Rx and Tx rings, free the IRQs, free the rings)
instead of calling ice_down() on NAPIs that were never enabled?

>  err_set_qs:
>  	ice_vsi_free_irq(vsi);
> +err_stop_tx:
> +	ice_vsi_stop_lan_tx_rings(vsi, ICE_NO_RESET, 0);
> +	if (vsi->xdp_rings)
> +		ice_vsi_stop_xdp_tx_rings(vsi);

[Severity: Low]
This isn't a bug, but the return values of ice_vsi_stop_lan_tx_rings() and
ice_vsi_stop_xdp_tx_rings() are ignored here, and the descriptor rings are
then freed at err_setup_tx. Going on with the teardown matches what
ice_vsi_close() does.

On a failed disable, ice_vsi_stop_tx_ring() only logs through dev_dbg().
ice_down() adds a netdev_err() for the same case. Would it be worth logging
a failed Tx queue disable here the way ice_down() does?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207102028.1027184-1-poros%40redhat.com
