Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F0860A2613
	for <intel-wired-lan@archiver.kernel.org>; Sun, 29 Nov 2026 00:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LNzGjFQs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWeLkb7v
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1718060619;
	Sun, 29 Nov 2026 00:37:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LMd9debfIj9C; Sun, 29 Nov 2026 00:37:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ACE8A60632
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795912632;
	b=EApT1LQ5KdeUULyrupRs5ulDzmpkSDtNV7VxrjTT1ZTh3RQU1+E6H81jHzUvRJXm2COb
	 RLMrvm0tO8befIpXtj/PoT26FhY5GjJqhqF4VQ8/1Y3sn1TK9diWhoYjmPXZogogek4QS
	 p1iVTi1YZc/laXIBPRRYEX/W5VdIbWDwQeYfbS+AnSSOfQAJpTJLQDGMWNncHiHw2rSxu
	 UEn9J8Jt5N3ha/U7JOhk7wdHgkiofHrOn6psa3/x80ixIkrAsOMFXSnOMnCUphSF8xmEl
	 WkEwl02ENdkNeCPuvrD9JuNNh5/smuSbKczyy+4tcXzJqigvbumy2yikZIOfbl2ii6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795912632;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kpHARFiZg1sm53i4FkJm3ttTLca6QFWU8cP1YHTrW64=;
	b=KDKyxWdNLLoBOJRpcMM3ufg0Oc2VhbeTFFiOEm3Ct2aV/HHGohTQh2qAPnzZW1JQV0DJ
	 2kFUKk/12qRJCdWKL0MLW7Z/QYE9FCZwDB50DHm+zYVQwnDNPCE6iJu9hXRieoGKNMKAq
	 mjE1tMuXsWTbIZpMG3lfW3gMlgMyl4yhu2twO0scHGGF/NUOhdusXGfEyyyujmY5Le1ex
	 Zi36p7WazNKG6m+4ROEQokExnLgdq61m5DddviJS6qmdjnlMVLxfvofFI4UjcOaElKTvH
	 n0q2jj8KzD3kd52gfz+W3PJWsoq6hB4Q7x2ZewtfXyYax4zeCTPc3NLOp2TVQ5p9zxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795912632;
	bh=kpHARFiZg1sm53i4FkJm3ttTLca6QFWU8cP1YHTrW64=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LNzGjFQsZupYVO4M0PCsQlIbnH5UvUwX0vpwKkxon/2x70xdHTjYBEakUOTfEVMit
	 1P48rtIS0s4wwr20LpCPwbAzXKsyi50UmkfBW+R8z97YOFmPsv4BjrOPwfumnaSWbi
	 +ern4sl09zQqoC+rOn80X1l8jrRlarYOyNJzWM5HC99pRW9aY9bCNd/oNdTMtXB7IV
	 oOJHiuKgpSjAWad4Fw9A3yKZ69khuuKQyKUraocOIjLHOVJ0UZUwwUzmGiesl6FANu
	 SKL0bUSg9n7gS7Kre7ZJlZEgtMNa66iAga2dnJRZgwNaJO/jjDV8HHtS8S23YxHUvs
	 dKAm0KLKRF7RA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ACE8A60632;
	Sun, 29 Nov 2026 00:37:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 393CC26D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 00:37:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2B8C840603
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 00:37:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R_L49Li1YauA for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 00:37:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EAA8140604
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=fWeLkb7v
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EAA8140604
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 00:37:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E140F602BE;
 Sun, 29 Nov 2026 00:37:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48791F00898;
 Sun, 29 Nov 2026 00:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795912628;
 bh=kpHARFiZg1sm53i4FkJm3ttTLca6QFWU8cP1YHTrW64=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=fWeLkb7vjj3DKqwGdPXFhesczekJfvSbQtaGkGv8Kqo3RqaHTm8v/lcx5QdjBDkEe
 RSFhW4l8WinG8/LFR/FU2gCuhY+kev+ZI6TILA6Pek0MfL0FSQJ/Dt2t/ShfCLWnTG
 X5ewqVhgK8rp5JGqho6ZKFkMGEeYbF3GRjP1W5nHtWuL9NN9l/0k8zHU5VkywrYnnC
 lNnsidichhDe01Tq2NLfRTz2x4rAonQtPbZ0gdWaP+FYhRWhtbuYa2xvWtVVccA7Cf
 jqt0a8FUo/ULnmNRgsHmk53qW23P+fnBuTQY+1w3zMhv8UYsxLf7hwH4yShhtBI9AA
 vePoEOExIe6Jw==
Subject: Re: [PATCH net v5 3/6] igb: keep the stack's Rx queues that still
 have an XSK pool
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, kurt@linutronix.de, joe@dama.to,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 29 Nov 2026 00:37:07 +0000
Message-ID: <179591262735.3135.13991879696193077438@kernel.org>
In-Reply-To: <20261124235723.1135808-4-antonio@mandelbit.com>
References: <20261124235723.1135808-4-antonio@mandelbit.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] igb_set_real_num_queues()
  (drivers/net/ethernet/intel/igb/igb_main.c) keeps…

--

igb: keep the stack's Rx queues that still have an XSK pool

When igb lowers its own queue counts (an MSI fallback on resume, or a VF
enable), this patch keeps netdev->real_num_rx_queues up to the highest
queue that still has an XSK pool. That way the pool can still be found
and disabled. The count is lowered again at the next open.

Closes: https://lore.kernel.org/netdev/xupy6jbpnziq2qji54zjbvm7neggrwkxg3sfrhlolmrd6ysifl@zptk6ynkbu5f/

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 6b299a1429a8e..47a92447aab27 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -4125,6 +4125,26 @@ static int igb_sw_init(struct igb_adapter *adapter)
>  	return 0;
>  }
>  
> +/* ethtool refuses to remove a queue that still has an XSK pool. igb can't
> + * refuse when it lowers its queue counts by itself, so keep the stack's Rx
> + * queue instead, or the pool couldn't be disabled anymore: lower the count
> + * once it's gone, at the next open.
> + */
> +static int igb_set_real_num_queues(struct igb_adapter *adapter)
> +{
> +	struct net_device *netdev = adapter->netdev;
> +	unsigned int rxq = adapter->num_rx_queues;
> +	unsigned int i;
> +
> +	for (i = netdev->real_num_rx_queues; i > rxq; i--)
> +		if (xsk_get_pool_from_qid(netdev, i - 1)) {
> +			rxq = i;
> +			break;
> +		}

[Severity: Low]
Should this loop only keep queues whose pool is in zero-copy mode?

As written, any registered pool keeps the count up, including copy-mode
(XDP_COPY) pools. The comment above gives one reason for keeping the
queue: otherwise the pool couldn't be disabled. That reason only seems to
apply to zero-copy pools:

net/xdp/xsk_buff_pool.c:xp_disable_drv_zc() {
    ...
	if (pool->umem->zc) {
		bpf.command = XDP_SETUP_XSK_POOL;
    ...
}

A copy-mode pool on a removed queue is cleared by
__xsk_clear_pool_at_qid(). That function walks dev->_rx[] and dev->_tx[]
up to the allocated num_rx_queues and num_tx_queues, so the extra queues
were not needed for that case before this patch.

This case also looks easy to reach. igb only sets the real queue counts
through this helper, so before the first open real_num_rx_queues is still
16 from alloc_etherdev_mq(..., IGB_MAX_TX_QUEUES) in igb_probe(). While
the device is down, xsk_reg_pool_at_qid() accepts any qid below 16.

igb_xsk_pool_enable() rejects a zero-copy bind on such a queue:

	if (qid >= adapter->num_rx_queues)
		return -EINVAL;

If neither XDP_ZEROCOPY nor XDP_COPY is requested, xp_assign_dev() falls
back to copy mode and leaves the pool registered at that qid. An explicit
XDP_COPY bind skips the driver entirely.

On the next __igb_open(), or after a VF enable or MSI fallback with only a
copy-mode socket on a removed queue, this loop finds that pool and calls
netif_set_real_num_queues(netdev, num_tx_queues, qid + 1). The stack would
then report RX queues that have no hardware ring (rx-N sysfs entries and
netdev-genl queue dumps) until the socket is closed and the device is
reopened.

Would checking pool->umem->zc here limit the behavior to the case
described in the commit message and the comment?

> +
> +	return netif_set_real_num_queues(netdev, adapter->num_tx_queues, rxq);
> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261124235723.1135808-1-antonio%40mandelbit.com
