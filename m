Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7324C606A33E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 05:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3V1f45a6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFmYc0lm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4B21480AA0;
	Fri, 11 Dec 2026 05:24:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OqzerpYb5GW4; Fri, 11 Dec 2026 05:24:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4DAD9810F7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796966659;
	b=shWajJ5nYYqcAIl5miZhrgrguSj/IuMzrpAblE2DqMVPNvwsbavyuvwZHS46Cv6Sxn/8
	 uY3175ybYov12LtrlB/+UQSfinuPJWIetD+YQvjhHiAqznhdiSPi5D4SBNpiUJr+qSAXJ
	 Q29hPJQVRTyh8g6jg44jWKH0Ch5I3H6jAxPXi6+tK2xd1WTPGYJranCICMChWuo2C+IV/
	 LvvmGpXQlxpd1yW2KM7L9Ln4Yl75N28nt59EIqY/hbd+b4tEhq8DLP8wVvInYtXshpRRM
	 MNdCr0S74Zx7JYIYZcnTi16teY4PyRPA/77wH90uTDkCTaedLnc6uSxmEMaL/n1w2HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796966659;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TiVe6ftZ3Yks+AZm9uamW3L380WTD2OccsySGCziRyE=;
	b=iii8DKDgh70RqjTj42XM7gzWDDtbABzE3TSu9xpkbz/KYif2Vt79V6bJKshFcF/RHNKu
	 plPLlM9Pot5ffvuhRmkdNHko18MTFXLQpGSxRTJEv8pmlQubiUCGmY2yS2rtGjGPVDwnw
	 tSUetP7yDrFbPbuUlr1PqXGLzLOFfIFtDilJFNmWhvCi/Q+OT4QpLh5LLA+C33pAQOtIr
	 0ZdFspe65PlzPs3Wv+WPr3rRuqMr5HTs7nc6Im7PI6dHDB9NBrNVZCM7g77tuDG8vpaEe
	 5cPI/AGge78VbSa5MxYjUMGXGzLbiL4b92QpT/qv6UusSPvEkzyzgQavxavysdI4vpg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796966659;
	bh=TiVe6ftZ3Yks+AZm9uamW3L380WTD2OccsySGCziRyE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3V1f45a6akk2+d1ujelIiBI6+J5EWTFj1VI5n3kA94Fn+9IfitrgnaZi7JeJ4FYW4
	 8pO0hIYY9uRJZq33voZjK7IRnLj1MkGU3VdPBq4DQ9DJ7XJR/FFfKxK7uXzazyJWeR
	 8nDIr34RZbF0kNGoINrZ0PY/1fY/qTPU4THEYGM18sgv9Lbu22WieSPn6LyqoHfApP
	 spmnTbauzovCrAUbC/sQjguusDvR29u0dIswhmNrLbeOOQBRH/a7cNDBfU93zm6ViM
	 O+7/cEPFu8D0RKhvus2EXKOJ35lpsqHdatQbaYtzTFRYdkqkur++NEl27HGUAo6Sr5
	 WGg3ORtPGJMmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DAD9810F7;
	Fri, 11 Dec 2026 05:24:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E68F9426
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 05:24:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E482560642
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 05:24:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y3n6yJtL-N9g for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 05:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0E61605D1
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VFmYc0lm
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C0E61605D1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 05:24:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C8BD544021;
 Fri, 11 Dec 2026 05:24:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1CF1F0093B;
 Fri, 11 Dec 2026 05:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796966655;
 bh=TiVe6ftZ3Yks+AZm9uamW3L380WTD2OccsySGCziRyE=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=VFmYc0lmZrKlhhtgsosnne5LbNNgdLKnd6lLXDttnKr8rfnVGqOfbTOuxOOQaqaXr
 CCxXlaTesz0ORWOg6Oih5Br2/kvWupPysfRWtbBDoiejhDTVoKhPqFgqHCGMGQ+TlB
 wiZQpVIcKLzluGacx3UA/7Gb6ZMrol4tY4GLLFERUsVcCAOCye+EXOHAXHgrC+yrsd
 mjZYVlOElHp0NQIkW7UD9m6GNrnlZQH+rl1wBzlTptgIp0pCgoU5hidtlLMubKSEVE
 zZ5zc5xbsIPELaDwLvQs63YROkjJQdToqMvC7HUbH0R34ccY9wm9weJAPiPnkN15hT
 ctFbHy+JVi+aQ==
Subject: Re: [PATCH net v3] iavf: restore queues after failed VF reset
From: netdev-bot+sashiko@kernel.org
To: cldlss@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, marcin.szycik@linux.intel.com,
 mateusz.palczewski@intel.com
Date: Fri, 11 Dec 2026 05:24:14 +0000
Message-ID: <179696665454.3148.7507484044997613001@kernel.org>
In-Reply-To: <179673965847.30703.2970703696432316538.iavf-v3@gmail.com>
References: <179673965847.30703.2970703696432316538.iavf-v3@gmail.com>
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit says the IRQ request helper now owns partial-
  request unwind, and it removes the second free from the…
- [Medium] When a non-split ADD batch fails to send,
  iavf_add_ether_addrs() sets f->add = true again on the filters…
- [Medium] iavf_add_ether_addrs() now treats any non-zero result from
  iavf_send_pf_msg() as "unsent".

--

iavf: restore queues after failed VF reset

This patch moves the queue-start sequence out of iavf_open() into
iavf_start_queues(). It runs that sequence from iavf_finish_config() when
a registered VF with IFF_UP is left in __IAVF_DOWN after a failed reset.
It also reconciles MAC filters before the restart, re-marks unsent ADD
batches in iavf_add_ether_addrs(), and makes iavf_request_traffic_irqs()
own the unwind of a partial IRQ request.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..7ecb1c6d0ba9d 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -558,6 +560,10 @@ iavf_request_traffic_irqs(struct iavf_adapter *adapter, char *basename)
>  free_queue_irqs:
>  	while (vector) {
>  		vector--;
> +		if (!adapter->q_vectors[vector].tx.ring &&
> +		    !adapter->q_vectors[vector].rx.ring)
> +			continue;
> +		netif_napi_set_irq_locked(&adapter->q_vectors[vector].napi, -1);
>  		irq_num = adapter->msix_entries[vector + NONQ_VECS].vector;
>  		free_irq(irq_num, &adapter->q_vectors[vector]);
>  	}

[Severity: Medium]
The commit message says "Let the IRQ request helper own partial-request
unwind ... avoid freeing the same IRQs again in the shared queue-start
caller". iavf_start_queues() was updated for this. Does the other caller
of this helper, iavf_reset_step(), still free the same IRQs a second time?

Here is the path when IAVF_FLAG_REINIT_MSIX_NEEDED or
IAVF_FLAG_REINIT_ITR_NEEDED is set and running is true:

iavf_reset_step()
    iavf_reinit_interrupt_scheme(adapter, running)
        if (running)
            iavf_free_traffic_irqs(adapter);
    ...
    err = iavf_request_traffic_irqs(adapter, netdev->name);
    if (err)
        goto reset_err;
    ...
reset_err:
    if (running) {
        set_bit(__IAVF_VSI_DOWN, adapter->vsi.state);
        iavf_free_traffic_irqs(adapter);
    }

Suppose request_irq() fails at vector k. The unwind loop above frees
vectors 0..k-1. reset_err then calls free_irq() on every queue vector
again, including vector k and the vectors after it that were never
requested.

The same second free can happen in two other cases:

- iavf_setup_all_tx_resources() or iavf_setup_all_rx_resources() fails
  after iavf_reinit_interrupt_scheme() has already freed the IRQs.
- iavf_reinit_interrupt_scheme() itself fails in iavf_request_misc_irq().
  msix_entries is still non-NULL at that point.

Would each of these free_irq() calls hit the "Trying to free already-free
IRQ" warning in __free_irq()?

[ ... ]

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> index e6b7e8f82c7c1..d55c00b38fe9d 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c

[ ... ]

> @@ -621,12 +621,28 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapter)
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
>  
>  	ret = iavf_send_pf_msg(adapter, VIRTCHNL_OP_ADD_ETH_ADDR, (u8 *)veal, len);
> -	kfree(veal);
>  	if (ret) {
> -		dev_err(&adapter->pdev->dev,
> -			"Unable to send ADD_ETH_ADDR message to PF, error %d\n", ret);
> +		/* Preserve the unsent batch for recovery retries. */

[Severity: Medium]
Does this treat a write-back timeout as "unsent"? Any non-zero return from
iavf_send_pf_msg() re-marks the whole batch, and that includes
IAVF_ERR_ADMIN_QUEUE_TIMEOUT.

iavf_asq_send_command() hands the descriptor to firmware before it waits
for completion:

	if (!details->postpone)
		wr32(hw, IAVF_VF_ATQT1, hw->aq.asq.next_to_use);
	...
		iavf_debug(hw, IAVF_DEBUG_AQ_MESSAGE,
			   "AQTX: Writeback timeout.\n");
		status = IAVF_ERR_ADMIN_QUEUE_TIMEOUT;

So the PF may already have received and applied the ADD. If its success
reply arrives later, iavf_mac_add_ok() skips the entries that were
re-marked:

	f->is_new_mac = false;
	if (!f->add && !f->add_handled)
		f->add_handled = true;

Those entries stay pending, so the next ADD batch sends them again. For
split batches that is after the 2000 ms retry_add delay. Otherwise it is
on the next address change.

The commit message says this "avoids resending acknowledged filters
against the ICE PF's pre-deduplication quota check". Could this duplicate
push take an untrusted VF over its MAC quota? The PF would then reject the
whole message, and iavf_mac_add_reject() would delete every is_new_mac
filter.

Before this patch, a send failure never caused a resend.

> +		spin_lock_bh(&adapter->mac_vlan_list_lock);
> +		list_for_each_entry(f, &adapter->mac_filter_list, list) {
> +			/* Failed primary changes are rolled back by ndo_set_mac. */
> +			if (f->is_primary &&
> +			    !ether_addr_equal(f->macaddr, adapter->netdev->dev_addr))
> +				continue;
> +			for (i = 0; i < count; i++) {
> +				if (ether_addr_equal(f->macaddr, veal->list[i].addr)) {
> +					f->add = true;
> +					break;
> +				}
> +			}
> +		}
> +		spin_unlock_bh(&adapter->mac_vlan_list_lock);

[Severity: Medium]
When a non-split batch fails to send, the filters get f->add = true again.
Is IAVF_FLAG_AQ_ADD_MAC_FILTER ever set again? iavf_add_ether_addrs()
clears it before the send:

	if (!more)
		adapter->aq_required &= ~IAVF_FLAG_AQ_ADD_MAC_FILTER;

iavf_process_aq_command() and the new retry_add check in
iavf_watchdog_step() both depend on that flag. In __IAVF_RUNNING, nothing
appears to send the re-marked filters again.

The new recovery path seems to run into this directly:

iavf_finish_config()
  iavf_start_queues(adapter, true)
    iavf_reinit_mac_filters()   <- sets IAVF_FLAG_AQ_ADD_MAC_FILTER
    ...
    iavf_up_complete()          <- state becomes __IAVF_RUNNING

So the watchdog sends the replayed ADD for the first time in RUNNING. If
that send fails, for example with IAVF_ERR_ADMIN_QUEUE_FULL or
IAVF_ERR_ADMIN_QUEUE_ERROR, the DOWN-state retry added to
iavf_watchdog_step() no longer applies.

A manual down/up does not help either. iavf_add_filter() on an existing
filter only clears f->remove and does not set the flag.

Could the VF then stay RUNNING with carrier while its UC/MC or primary
filters are not programmed on the PF? Split batches keep the flag set and
are retried. Should this path also set IAVF_FLAG_AQ_ADD_MAC_FILTER again?

> +		dev_err_ratelimited(&adapter->pdev->dev,
> +				    "Unable to send ADD_ETH_ADDR message to PF, error %d\n",
> +				    ret);
>  		adapter->current_op = VIRTCHNL_OP_UNKNOWN;
>  	}
> +	kfree(veal);
>  
>  	return ret;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179673965847.30703.2970703696432316538.iavf-v3%40gmail.com
