Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C7A606A334
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 11:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XlFIHK3P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCo5tFjZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D966340A43;
	Sun, 20 Dec 2026 11:03:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gIzsAPrEpR1J; Sun, 20 Dec 2026 11:03:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DBA2640A37
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797764580;
	b=XHbZPyomjPtSpOm7tlJRG1UEcClx0VDhE+v9iM4LknVHn6etTUTxVAaEz4IjfmEJllKX
	 gNCXBYZtWDuEywzVPXlushpq9v2hSRF1yoF/c8kX764R+9IiN4oo/kaN5mwmlnXM+5A29
	 XJgbVIHMQTTC6TVijK8tlccmByzgUc3YouAucQppkEk/CtLpZ/rtuMZOh53WE7t8PIVG6
	 kPPwtqY6GOImLS5irNnWf1qOv4UIfXAI3XWbD5edsP3fpKU1sl2sXBHFzcpDL6KyBMP+b
	 yrSTeRZ56f3RAZM+1dSgel5xOiK/PtvgxhAEjQ9xsXKY+UfBMBK8SrBSlKck9qxNERw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797764580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wY/Y6hBHQMNg/YAhOa8Obq1EMPE5IEsJXlfu1ub4faU=;
	b=JRNiAY56i+GH9HPue8+KDMtMfIFhwHbkRPnBRRAZqoN3/mAEstMzgYMnSW1k/JP4T1km
	 iKwQ/aWiqElh/jeV+mybFnAtuhtA3gJERKQ7bkjQFnSw1NGuD8Jzeq3glf7rE5g71badP
	 3qjlXHSam+vEBT/lGxtR2q/AUkTai8l9xMvaW8m6ZwUNgRlgDIzwzG1wLK1TTY+JhGguh
	 Uv0f7t0hifWCkmrLpwHZtQYrRFTdo/ga4DcQvZwm0LfLlRKsyro/ehIQkLeaVeNxEhgoz
	 dz1f6CvLnZVyWlNMAZB2begdIHfYeIqqrX8PbWKdCQbEmRLX/L+NGODEHWw/Sl+uSDQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797764580;
	bh=wY/Y6hBHQMNg/YAhOa8Obq1EMPE5IEsJXlfu1ub4faU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XlFIHK3PjmAqMCMs12rbqOTTN7E64e+4OEOOWwrstLZ4aLOJ/g+/uXuNNMBzXB/nx
	 7Gp/PqdNUcO03WB3kEop0Lnzkjt2I0FSZrtGnqUutsHwVRdlrUmPDJkUc77WbWWbfc
	 dFBXmfFmrg8zx7z9ird8FRfr/3B4JVULKLwggcVnsivcgSzTg6tnLns6GSYw6ZE6JP
	 ubTg1lczZrLnZDd1muhYNM61GrsrrqBNTANpQhryWCJeEMVC7fvT6ZiOOlhytRTkmy
	 j9Sa2cKrdf6Y8lUudDBn8fFadu5bnIodmDT4k9J1a3IZ0nEqoLExwgKwrspshmV0il
	 fMDye1UuThzFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBA2640A37;
	Sun, 20 Dec 2026 11:03:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A89109DF
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8DB7C6063A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WDNsRHUU6LTr for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 11:02:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7790B60629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=gCo5tFjZ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7790B60629
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 21F016119B;
 Sun, 20 Dec 2026 11:02:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EBBF1F000DC;
 Sun, 20 Dec 2026 11:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797764575;
 bh=wY/Y6hBHQMNg/YAhOa8Obq1EMPE5IEsJXlfu1ub4faU=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=gCo5tFjZvVqFLM2RaznerAbFfwCWHfdXcioXDfRuodsVtC88FQFu5zJiHZOi2pBPi
 fD3yyoyr6EpLAJYaPEgChEPj2O61FZdTXhintvVdXAbveP+nxnY/YyOj+I/wwwbSUw
 EN/jTT+554xWiOqXoSNEVkfzH/q+iKNVJ+F1MU9g1U84HS6Oxow2YXh1EHIW2R4VN3
 fmgHhXZOGZg1Q/hY36VHtzZEGKeZNSIhwGD2SPVX6ikynRHPHb664qF6ExkjAs90cZ
 /cCAmZyVJMNeLHuzOET9VGynqIwI8tf19kJArTnLmJWsN7/dwBr0JwNVSeBE+t9EEI
 bCo0lzEHojFXQ==
Subject: Re: [PATCH net v9 5/6] igb: keep the stack's Rx queues that still
 have an XSK pool
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
 john.fastabend@gmail.com, sdf@fomichev.me, sriram.yagnaraman@ericsson.com,
 kurt@linutronix.de, maciej.fijalkowski@intel.com, hkallweit1@gmail.com,
 joe@dama.to, rafael@kernel.org, sven.auhagen@voleatech.de,
 netdev@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 20 Dec 2026 11:02:54 +0000
Message-ID: <179776457409.3147.14565390060631946663@kernel.org>
In-Reply-To: <20261216102346.2580138-6-antonio@mandelbit.com>
References: <20261216102346.2580138-6-antonio@mandelbit.com>
X-sashiko-severity: Low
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In drivers/net/ethernet/intel/igb/igb_main.c,
  igb_set_real_num_queues() keeps netdev->real_num_rx_queues at the…

--

igb: keep the stack's Rx queues that still have an XSK pool

When igb lowers its own queue counts, either on an MSI fallback during
resume or when VFs are enabled, this patch keeps the stack's real Rx queue
count up to the highest queue that still has a zero-copy XSK pool. That
lets the pool be disabled and its DMA mappings unmapped. The count is
lowered again at the next open.

Closes: https://lore.kernel.org/netdev/xupy6jbpnziq2qji54zjbvm7neggrwkxg3sfrhlolmrd6ysifl@zptk6ynkbu5f/

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 7b93c0d53c381..da504264356eb 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -4172,6 +4172,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
>  	return 0;
>  }
>  
> +/* ethtool refuses to remove a queue that still has an XSK pool. igb can't
> + * refuse when it lowers its queue counts by itself, so keep the stack's Rx
> + * queue instead, or a zero-copy pool couldn't be disabled anymore: lower the
> + * count once it's gone, at the next open.
> + */
> +static int igb_set_real_num_queues(struct igb_adapter *adapter)
> +{
> +	struct net_device *netdev = adapter->netdev;
> +	unsigned int rxq = adapter->num_rx_queues;
> +	struct xsk_buff_pool *pool;
> +	unsigned int i;
> +
> +	for (i = netdev->real_num_rx_queues; i > rxq; i--) {
> +		pool = xsk_get_pool_from_qid(netdev, i - 1);
> +		if (pool && pool->dev) {
> +			rxq = i;
> +			break;
> +		}
> +	}
> +
> +	return netif_set_real_num_queues(netdev, adapter->num_tx_queues, rxq);
> +}

[Severity: Low]
Because this keeps a count and not only the queues that hold a pool,
the queues between adapter->num_rx_queues and the zero-copy queue are
also advertised to the stack. Is that intended?

For example, with num_rx_queues=1 and a zero-copy pool on queue 2, this
sets real_num_rx_queues=3. Queue 1 has no pool and no igb ring.

The core bind check in xsk_reg_pool_at_qid() only looks at the real
counts:

net/xdp/xsk.c:xsk_reg_pool_at_qid() {
    ...
	if (queue_id >= max(dev->real_num_rx_queues,
			    dev->real_num_tx_queues))
		return -EINVAL;
    ...
}

Before this patch, a new AF_XDP bind to queue 1 failed there with
-EINVAL. With this patch it passes the check.

A zero-copy attempt then reaches igb_xsk_pool_enable(), which rejects
it:

	if (qid >= adapter->num_rx_queues)
		return -EINVAL;

Without XDP_ZEROCOPY, xp_assign_dev() takes the copy mode fallback:

err_unreg_pool:
	if (!force_zc)
		err = 0; /* fallback to copy mode */

An XDP_COPY bind succeeds directly.

Can this leave a copy mode socket bound to a queue that igb never
receives on?

At the next open, igb_set_real_num_queues() skips copy mode pools
because pool->dev is NULL, so it lowers the count again. That pool then
stops showing up in xsk_get_pool_from_qid() until the count grows.

Until then, the stack's view (sysfs rx-N, netdev-genl, the XSK bind
range) also disagrees with igb's own counts. Those are
igb_get_rx_ring_count(), the ethtool channel and stat counts, and the
igb_xsk_pool_enable() limit.

This doesn't look like a memory safety problem. __xsk_clear_pool_at_qid()
clears up to dev->num_rx_queues, and igb_xsk_pool_disable() checks the qid
against adapter->num_rx_queues before touching a ring.

Would it make sense to refuse XSK binds to queues at or above
adapter->num_rx_queues while the count is raised? Or could the commit
message mention that the intermediate queues stay visible to the stack
for this window?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102346.2580138-1-antonio%40mandelbit.com
