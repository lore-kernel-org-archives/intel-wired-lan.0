Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC85E606A32C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 16:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FejR4Ygy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1LTahgF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95811606D9;
	Mon, 14 Dec 2026 16:15:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DM_YHWDuZkJ6; Mon, 14 Dec 2026 16:15:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8FA2A60786
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264925;
	b=QdjRx05x3gGYFaTjskyfJ4ZpwV7yJjd58X7VOtCaQo1swYrv9t8WsSs+rBKqVSMYQ8MV
	 WYo5zEcuJdGEMQds1Bvy99wEJeQtL2cpOdrZRg1Nl3+vu3bskHqw5/amLe5hF9+qqEzY+
	 82qJ6kq/aI647r8pgz4qZQeTs76N51vHI314Kr1I0x2gLFHwBv6I0ttsnebKoPSkLVvv+
	 +CoWbp+AbnWjLYnaFP+jpnkGt5YqvdkSk2nOXjGhJztfcvizptVs5tThfHholPgzHE/Rb
	 /FrJplaAgD9VYTiJK9gzcARhLtEDdP+z9bW8pDUkXYfokNjWm50m43tX3HIorG3mx6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264925;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uBKlpMpN0SXE8tvBfa58+O/RsS49o3tfDiwA7WCICZ4=;
	b=B2tsCnRt4smQrBDdP4kbWjuM6vcquH+wVlpjUX8IfU2d7c+Ohxe5nNuhaRanc6/MjY2T
	 LOG8sdbXGI4X9g6Rq02KsaZCp3Wqt2y70LgVoAM2px9IYxFMYSL2r3E9cjNujroV+hcFf
	 pVaKc52NADnkKkixdsf6feHCh4wy3rpzkcUpSVpzBsnQhusSqfPSo9ROa5xLg/sj6vF4a
	 lMWdsYCeC3R61pv1Ymg9ogEaCobk70efJQRjbcjyXUKA5fTwXoixlD90cnxTVNQ33tuD9
	 liOEwMzAki8xgKkhn/pyJpi7O+I+Dvc3RdLwpZ4plmA5HnChYVpq8m5whdttj/WW1WA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797264925;
	bh=uBKlpMpN0SXE8tvBfa58+O/RsS49o3tfDiwA7WCICZ4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FejR4YgysigId6CsU0si35R3BX/iSUY/ZvMODqzhkPlkIEjom4mVn8qM7LqTophAH
	 62rKLqBNKHGfWxWpD6gtFzRUik0nT0KsHGC/Awf4yGdf/ZN8WkkpUxyoabaA2F5Zqo
	 DR+QyLUiuqOhUbf8SwYoXwHNUmU5fQK08jhnczJTlHhtaVIEuETh8IUe61aBimVRKP
	 /q0Ae7mF0+zG+Xpebnm80JejdgNUhTqItG/64moKHe0lIa4rTRC3e2uQYyMqB67pLa
	 Np44+kxrP7o/0hJhb6t//aJf0ylJG4Z0uxaJPCHk1h3/klWNT00m3YUtOvBhDe9Zt0
	 PaVmr3gOIGEoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FA2A60786;
	Mon, 14 Dec 2026 16:15:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CD7D1BF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4EC7C4056B
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EiFKX7lQbMdf for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 16:15:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2DB7B40560
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=K1LTahgF
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2DB7B40560
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B593544FBA;
 Mon, 14 Dec 2026 16:15:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3405D1F01564;
 Mon, 14 Dec 2026 16:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797264922;
 bh=uBKlpMpN0SXE8tvBfa58+O/RsS49o3tfDiwA7WCICZ4=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=K1LTahgFtLtUifWCwcih7akZKvUoJbd3QJ35OpOxMbdhNihAcEvb1bzklxcnof7Au
 Pm2A/lUCl0B0ou5eNESBDMmItbxCFwPjib6K4ilE6jZsVEKSKf0rSEQ5FCGuu3GdqX
 iN+ACQMjwtWUgjmvpu5A9DenRuvvjiNXK0ibVvbSGphCtY+HPNXwFOha7l3xX+BDug
 2BOybn7xHyC9QM4b5q8EvdSkBnmlRkxHJdjv2zwc/em+eGtDNKbk3z9irkCjzELXW9
 2NxCnsG5APyMvEz4CwvZkkHKoeNQ3mvz5GwXHL6Nn4SC0bzcfXKhnIj9wzdAtD4qBh
 fWTFdYcR1Ap+A==
Subject: Re: [PATCH net v8 4/6] igb: keep the stack's Rx queues that still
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
Date: Mon, 14 Dec 2026 16:15:20 +0000
Message-ID: <179726492077.3136.16885153671533017453@kernel.org>
In-Reply-To: <20261210153450.1913294-5-antonio@mandelbit.com>
References: <20261210153450.1913294-5-antonio@mandelbit.com>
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The comment rewritten in __igb_open()
  (drivers/net/ethernet/intel/igb/igb_main.c) says the stack is told the…
- [Low] (Baseline: not confirmed as a bug.) The concern is that this
  patch only works on top of commit "igb: don't touch rings that don't…
- [Low] igb: igb_set_real_num_queues() reaches into internal
  pool->umem->zc

--

igb: keep the stack's Rx queues that still have an XSK pool

This patch adds igb_set_real_num_queues(). When igb lowers its own queue
counts, it keeps netdev->real_num_rx_queues up to the highest queue that
still has a zero-copy XSK pool. That way xsk_get_pool_from_qid() can
still find the pool and disable it, which avoids the "Failed to disable
zero-copy!" warning and the leaked DMA mappings.

Closes: https://lore.kernel.org/netdev/xupy6jbpnziq2qji54zjbvm7neggrwkxg3sfrhlolmrd6ysifl@zptk6ynkbu5f/

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 739926cf4847d..6800aea1a9beb 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -4128,6 +4128,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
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
> +		if (pool && pool->umem->zc) {
> +			rxq = i;
> +			break;
> +		}
> +	}
> +
> +	return netif_set_real_num_queues(netdev, adapter->num_tx_queues, rxq);
> +}

[Severity: Low]
This isn't a bug, but igb_set_real_num_queues() tells zero-copy pools
apart from copy-mode ones by reading pool->umem->zc. struct xdp_umem is
defined in include/net/xdp_sock.h with the AF_XDP internals. As far as
I can see, no other driver under drivers/net/ dereferences umem->zc
directly.

igb already makes this distinction elsewhere. igb_xsk_pool() in
igb_xsk.c treats a pool as zero-copy only when it has a device:

    return (pool && pool->dev) ? pool : NULL;

pool->dev is set only after the driver DMA maps the pool through
xsk_pool_dma_map(), and xsk_pool_dma_unmap() clears it again. A
copy-mode pool is never mapped, so pool->dev stays NULL. The map, the
unmap and igb_set_real_num_queues() all run under RTNL, so pool->dev
can't change while the loop looks at it.

With the umem->zc test, igb now has two different zero-copy checks.
That ties the driver to an AF_XDP core internal field, and the two
checks could drift apart later.

Could this use the same pool->dev test as igb_xsk_pool(), so the driver
stays on fields it already relies on? Or is there a case I'm missing
where umem->zc and pool->dev disagree for a queue kept here?

[Severity: Low]
This isn't a bug in the series as posted, but should the commit message
name its prerequisite?

With this helper, real_num_rx_queues can stay above
adapter->num_rx_queues. xsk_get_pool_from_qid() then returns a pool for
a queue that has no ring. igb_reset_q_vector() has already cleared that
queue's ring slot:

    adapter->rx_ring[q_vector->rx.ring->queue_index] = NULL;

This only works because of the earlier commit "igb: don't touch rings
that don't exist when disabling an XSK pool". That commit added a gate
in igb_xsk_pool_disable():

    if_running = netif_running(adapter->netdev) &&
                 igb_xdp_is_enabled(adapter) &&
                 qid < adapter->num_rx_queues;

Without it, igb_xsk_pool_disable()->igb_txrx_ring_disable() would
dereference the NULL adapter->tx_ring[qid] and adapter->rx_ring[qid].
Closing a zero-copy socket on a kept queue would then oops instead of
warning.

Both patches have the same Fixes: and Cc: stable # 6.14+ tags. This
patch also depends on "igb: fix RTNL assertions when resuming from
runtime suspend" for igb_rtnl_resume_task() and the rtnl_held branch.
So a clean backport without the prerequisite is unlikely.

Would it still help backporters to say explicitly that this patch
depends on the XSK ring commit?

>  static void igb_link_queue_napis(struct igb_adapter *adapter)
>  {
>  	int i;

[ ... ]

> @@ -4219,12 +4240,12 @@ static int __igb_open(struct net_device *netdev, bool resuming,
>  	if (err)
>  		goto err_req_irq;
>  
> -	/* Notify the stack of the actual queue counts. This needs RTNL: on
> -	 * runtime resume igb_rtnl_resume_task() does it.
> +	/* Notify the stack of the queue counts, keeping Rx queues that still
> +	 * have an XSK pool. This needs RTNL: on runtime resume
> +	 * igb_rtnl_resume_task() does it.
>  	 */

[Severity: Low]
This isn't a bug, but this comment says Rx queues that still have any
XSK pool are kept. igb_set_real_num_queues() only keeps a queue when the
pool is zero-copy:

    if (pool && pool->umem->zc) {

Copy-mode pools are also returned by xsk_get_pool_from_qid(), but the
loop skips them. The helper's own block comment does say "zero-copy".

Could this comment say "zero-copy XSK pool" so the two comments agree?

>  	if (rtnl_held) {
> -		err = netif_set_real_num_queues(netdev, adapter->num_tx_queues,
> -						adapter->num_rx_queues);
> +		err = igb_set_real_num_queues(adapter);
>  		if (err)
>  			goto err_set_queues;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210153450.1913294-1-antonio%40mandelbit.com
