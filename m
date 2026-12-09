Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A48606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=i/Rp5ZGM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNqc7+HN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 88ED580F29;
	Wed,  9 Dec 2026 14:21:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rgj1JuReTrI; Wed,  9 Dec 2026 14:21:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AE05180E78
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796826082;
	b=Dh8CjsDvA8xcU6sks3I0rblqbOhJvDGQG4LJgmgQD/IrGQoo5xCS5TQPGo3tlYyOlKGc
	 2r1clVGfvDKjD3LR4yjCFfjVqKHin6s97xQkDc16pqj+n/Cd7Ujb93FqCoIYS+QAcrrNu
	 SgmG8PD8Py4a46aRgYSEm288m95lp8HIhwrBDfxTWfju1LeJa0DB03+0G9IjM9AhyI6Mz
	 tQX3gGjXQ78zhCE3O5svDLDjoPQRg7MkrieQsgX2cm+HzRNPPNKJkIwrq1AEQGapywXTt
	 oujp1hVwzMVPtdHL804kL9DUzrKiBO95u3fvzoqlITh5lFgi9rmdTrz+MNGgruMPvrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796826082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=EaWoHXZvEeCR6XEgnP7sP0mOOJhf3BfXWF/i3CcGDF8=;
	b=GJ8Noe7mD4k63n7wvqea4h7VDLu8krXcl9BNKkXv9plEmWzRg9JW4H6D1413EKM8m3n1
	 NVEL2f6OZgGUWq7vgWq3YGoXTMgBWuOISg1FO70OL48Xo2hmK1ibfLTctBQr+s+b1jd3B
	 D3LgDQtAUJ0y1X0LcZI8ZWBWiDiKauVoi7/G8YYJLh7YCQKN2p8VFnIF+h87sHhxM6HlE
	 uFsm+sm20wmRZmBSZJZfo1hKQI3rENkmlQHq9r+gn3gynIXFQL9Bt5LfCxszLkgiBo+b8
	 Ycy8T4ucam9EGFs6NGM3qZtcOTYSt3ZvNuJAo/Hl+uDDWMOgDB5+C1pqUMC2QhS5HBw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796826082;
	bh=EaWoHXZvEeCR6XEgnP7sP0mOOJhf3BfXWF/i3CcGDF8=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=i/Rp5ZGM2NTjazREnc7hxpfbBuhkTDY4WZcnWrSbufBkKIrZYLiYN3yH4heMm00lZ
	 aEVShnYakSaVKJ5BHPeWw3wCf/3AzNwdVzEX85BhbFxPGQB9Q0e3uB6Mq2ziHSWHmb
	 cIk0BA6lltazUSXw89riPfOGJBS4v3rjbRqfickTv9w1cfoaZSkM8c94T5JAabHtMo
	 Y0cqzzwapzBiuqcxgtRcu1lGzOP3+iQu3ZP2Mope/j97m8n/jzf6AgcdcYBGbDarhX
	 lyETubRzMc3bkHulkQbNbl0wC7wo/i1Ql7zRzhiAaBC2c6s6Y+lpFEMWK4T/b1cf83
	 zDwmmCfmDAKnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE05180E78;
	Wed,  9 Dec 2026 14:21:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 48AB2317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:21:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3A59A40132
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:21:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P6y69R__hYqd for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:21:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 90A5E40118
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=PNqc7+HN
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 90A5E40118
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:21:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A74E76247E;
 Wed,  9 Dec 2026 14:21:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8461F00A12;
 Wed,  9 Dec 2026 14:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796826075;
 bh=EaWoHXZvEeCR6XEgnP7sP0mOOJhf3BfXWF/i3CcGDF8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PNqc7+HNRO27D6AWp62lHkJS2o5mTTnoVea2WTA3TJcBK9mN0uZAgyW/yeel0QleK
 +tHFkJhOLRKBkYpxh2brGlov8EhffWPq3JEzOhUgOOCNSHbD+Q36ICJxBtZDud0biN
 mu6WOoSnbfPIUp66uAbs+ZTdLQqRWlVhudLQZvXl9iqECM+31ExJZK6giuqxOAMSbw
 D6fBpffgu1Nn7a/kwpr9JutCwRTLPU6nxQ9JSua0AN5UvgkJUHVLfEZqntEEzsxI39
 yJ2mQ34uHI6pgb1d6FZX2NwNdCyyphDHBCaNe52e5/dJwH4sct4ZsZ+OIB+tdR3fq5
 tqo1glOeyw5zQ==
Message-ID: <sashiko-outbox-258904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] iavf: restore queues after failed VF reset
To: "Alexander Lopintsev" <cldlss@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179673965847.30703.2970703696432316538.iavf-v3@gmail.com>
References: <179673965847.30703.2970703696432316538.iavf-v3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:21:14 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iavf: iavf_request_traffic_irqs() detaches NAPI IRQ without
  re-attaching
- [Medium] iavf: unbounded recovery retries under rtnl_lock() with stats
  amplification
- [Medium] iavf: iavf_add_ether_addrs() drops retry flag on single-batch
  send error
--

commit c8968922a92f1ff43bdb20778b0c7955ab4e966f
Author: Alexander Lopintsev <cldlss@gmail.com>

iavf: restore queues after failed VF reset

This commit shares the queue startup sequence between iavf_open() and
iavf_finish_config() so an administratively up VF restarts its queues and
reconciles its MAC filters after a failed VF reset.  It also updates
partial IRQ unwind, watchdog retry pacing, and resume reset ordering.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/et=
hernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..7ecb1c6d0ba9d 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -558,6 +560,10 @@ iavf_request_traffic_irqs(struct iavf_adapter *adapt=
er, char *basename)
>  free_queue_irqs:
>  	while (vector) {
>  		vector--;
> +		if (!adapter->q_vectors[vector].tx.ring &&
> +		    !adapter->q_vectors[vector].rx.ring)
> +			continue;
> +		netif_napi_set_irq_locked(&adapter->q_vectors[vector].napi, -1);
>  		irq_num =3D adapter->msix_entries[vector + NONQ_VECS].vector;
>  		free_irq(irq_num, &adapter->q_vectors[vector]);
>  	}

[Severity: Medium]
Does detaching the NAPI IRQ here leave q_vector->napi permanently without
an IRQ association after a retry?

iavf_alloc_q_vectors() is the only place that attaches irq_num via
netif_napi_set_irq_locked(), and it does not rerun on retry.  After a
partial request_irq() failure, the unwound vectors keep napi->irq at -1
and NAPI_STATE_HAS_NOTIFIER cleared once a later attempt succeeds.

Without the notifier, affinity changes stop updating
q_vector->napi.config->affinity_mask, so iavf_napi_poll() can exit early
and call iavf_force_wb() on every poll.  Attaching irq_num with
netif_napi_set_irq_locked() after request_irq() succeeds would avoid this.

[ ... ]

> @@ -2974,6 +3070,16 @@ static int iavf_watchdog_step(struct iavf_adapter =
*adapter)
>  	case __IAVF_RESETTING:
>  		return 2000;
>  	case __IAVF_DOWN:
> +		/* Retry recovery, including a restart skipped before resume attach. */
> +		if (netif_running(adapter->netdev) &&
> +		    netif_device_present(adapter->netdev) &&
> +		    !(adapter->flags & (IAVF_FLAG_PF_COMMS_FAILED |
> +				IAVF_FLAG_RESET_PENDING | IAVF_FLAG_RESET_NEEDED)) &&
> +		    (!adapter->current_op ||
> +		     adapter->current_op =3D=3D VIRTCHNL_OP_GET_STATS) &&
> +		    !(adapter->aq_required & ~IAVF_FLAG_AQ_REQUEST_STATS))
> +			iavf_schedule_finish_config(adapter);
> +		fallthrough;
>  	case __IAVF_DOWN_PENDING:

[Severity: Medium]
Can persistent iavf_start_queues() failures here cause an unbounded retry
loop under rtnl_lock()?

When queue allocation or request_irq() keeps failing, every watchdog tick
reschedules iavf_finish_config() with no backoff.  Each attempt holds
rtnl_lock() across Tx/Rx ring allocation and teardown, plus
synchronize_irq() per MSI-X vector in iavf_irq_disable().

Allowing IAVF_FLAG_AQ_REQUEST_STATS through the gate lets ethtool -S wake
watchdog_task immediately via iavf_schedule_aq_request(), amplifying the
retries.  Inner helpers such as iavf_setup_all_tx_resources() and
iavf_request_traffic_irqs() also log without rate limiting on each retry.

Adding exponential backoff to recovery retries and rate-limiting the inner
error logs would prevent sustained rtnl_lock() contention and log floods.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/ne=
t/ethernet/intel/iavf/iavf_virtchnl.c
> index e6b7e8f82c7c1..d55c00b38fe9d 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c

[ ... ]

> @@ -621,12 +621,28 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapt=
er)
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
> =20
>  	ret =3D iavf_send_pf_msg(adapter, VIRTCHNL_OP_ADD_ETH_ADDR, (u8 *)veal,=
 len);
> -	kfree(veal);
>  	if (ret) {
> -		dev_err(&adapter->pdev->dev,
> -			"Unable to send ADD_ETH_ADDR message to PF, error %d\n", ret);
> +		/* Preserve the unsent batch for recovery retries. */
> +		spin_lock_bh(&adapter->mac_vlan_list_lock);
> +		list_for_each_entry(f, &adapter->mac_filter_list, list) {
> +			/* Failed primary changes are rolled back by ndo_set_mac. */
> +			if (f->is_primary &&
> +			    !ether_addr_equal(f->macaddr, adapter->netdev->dev_addr))
> +				continue;
> +			for (i =3D 0; i < count; i++) {
> +				if (ether_addr_equal(f->macaddr, veal->list[i].addr)) {
> +					f->add =3D true;
> +					break;
> +				}
> +			}
> +		}
> +		spin_unlock_bh(&adapter->mac_vlan_list_lock);
> +		dev_err_ratelimited(&adapter->pdev->dev,
> +				    "Unable to send ADD_ETH_ADDR message to PF, error %d\n",
> +				    ret);
>  		adapter->current_op =3D VIRTCHNL_OP_UNKNOWN;
>  	}
> +	kfree(veal);

[Severity: Medium]
Should this error path also re-set IAVF_FLAG_AQ_ADD_MAC_FILTER in
adapter->aq_required when a filter is re-marked?

When more is false (a single-batch request or the last chunk of a split
batch), IAVF_FLAG_AQ_ADD_MAC_FILTER is cleared before iavf_send_pf_msg().
Once adapter->state is __IAVF_RUNNING, iavf_process_aq_command() ignores
the error return and leaves the restored f->add filters unscheduled.

Without IAVF_FLAG_AQ_ADD_MAC_FILTER set, the watchdog never retries
iavf_add_ether_addrs(), leaving those MAC filters missing on the PF and
silently dropping RX traffic for them until another MAC change or VF reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179673965847.30703.=
2970703696432316538.iavf-v3@gmail.com?part=3D1
