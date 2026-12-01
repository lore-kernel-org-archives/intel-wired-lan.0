Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB24606A680
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 22:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MxPKhU+5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lgyf0DCR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8272D81EAE;
	Tue,  1 Dec 2026 22:20:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FVdpHuuWgCie; Tue,  1 Dec 2026 22:20:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B7D681115
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163645;
	b=Z9c+JVcDCYFEJZR8TJElWwKqt+fFeDOWiyRPa/A7vY+DE6ux1O8hRA8ZwN6hc3vsw4z0
	 iIQmPcsFxAL0JTZzWxGLemFKqpUovn0o27SsbsoJ6OR2KI6l/mz9wypMIALHTqlhLxElV
	 4MatAPSdw198AaT9mr/ApPzNIDSimfv3d+r1XV8Zpic5AExC1velaEINq73XaAfJSBrQE
	 xHczx/erxJYLMKJkcudzdJ4dI5vtV3kGmnrxCIgU9J1oz7qByK82umD6H25Rt8duEyWBl
	 uSUAhAbd81u7A0NStvHzwObq3wLJCRfDfpAF9xiwXDFZAhLLSCiRCxVqTxKQO3XzHeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163645;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sLeTCPjOyXsWO7vn05owofvP6H0LXf/5E0iu3y4Ws4w=;
	b=D9Fec+ZaNOTjKb0CgSpwnXu4n1WRnQ9U6g++DbFajW0Iju0Jg94LSA62otmjdLf9QzDd
	 Zw/XUX57eVqOMzZQh9p1OWx3lXT+Qy4aXfy6Ym80DFlyVhDCD+xtCIPKG0oF5dVhR1Yph
	 +QAlrGBPzjh7e4l+LQ3S4K5Ctdpj9lKx/a1CYzGeKz4S7/MrUnlrzjGhmHHzeMUMjxech
	 ptJTFDNPlCvmzqmcJEsXhxEIJfIapsldOOazet20+i1/F7BeDTXGMdc6BBCUtEiFdAGBA
	 m79lztE3AOdlQjizBre1ZVpOEWVs5hGaE2HCRBvBCwBmBPsMIY8IpLHwpN+13w31Zzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lgyf0DCR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796163645;
	bh=sLeTCPjOyXsWO7vn05owofvP6H0LXf/5E0iu3y4Ws4w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MxPKhU+5dwFrJV6EUKcQUugKmMsDvmeJLWF9/SoRFEnBQCCNeOEb1VEqFDHt40ZlC
	 Px6S+CWyeR23boY04FkpjaZuYxI+sj7l/OVDBC9ReO8StkTKCtKZgz+9C6hcBc2ryF
	 WzZRrW9/2IWhf/a2nXt1VJGSYWui/KIr4ZZw8m6Ro4ncL6UeZQfhmXQhMS5HNLZMn+
	 ucfAc4RX5som3h/QSKf/TkpLZlXk4MdEj0SvFi01YP5KHs8wY+eARGI4ZDb7uYGBzn
	 idlOXYf1mpxUj9Vjc9qe1clT7AUhYQUegHK153iFu3qX2ErkIRrw9rEX0iJNZJyuUN
	 z5/Vx9XJrPSsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B7D681115;
	Tue,  1 Dec 2026 22:20:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DED87AFC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C4491810D9
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ApY8CdVHE51 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B59D281115
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Lgyf0DCR
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B59D281115
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 41DF761871;
 Tue,  1 Dec 2026 22:20:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5CA1F00893;
 Tue,  1 Dec 2026 22:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796163640;
 bh=sLeTCPjOyXsWO7vn05owofvP6H0LXf/5E0iu3y4Ws4w=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Lgyf0DCRluPxNZsgwC5LrYf9mN8MrSafYzcNJIjLai5XG5YQOTWk+b+mYJNK62HFU
 h1OpyLVy8b1X6HFJCmHuUZcOB8qeB/dNdqm/fqX8Nn3/qYXOwyfTA6PHem2nmk/lNY
 DrjkqZbDCR+f4+PTqb1sYXdgALcL4rpbXE/+oGPGYg9o1P694sE/CMShXDMuI2cYi/
 VYRRjVdKOiw5e7MouQQDkGROjdYETMgIoWQtXObwBuqaXZwvNySBnMy4dUTiKw3NL/
 lO5pwWO7AQvCUt9S4Fv5oSW1cjAZT1seeto55cQkzYCQWdGq63H0bX4UjsApFRqf7U
 L6Dl/FLiINsEg==
Subject: Re: [PATCH net v6 4/7] igb: keep the stack's Rx queues that still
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
Date: Tue, 01 Dec 2026 22:20:39 +0000
Message-ID: <179616363905.3146.10706452251262063361@kernel.org>
In-Reply-To: <20261130213740.3323814-5-antonio@mandelbit.com>
References: <20261130213740.3323814-5-antonio@mandelbit.com>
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

- [Low] After this patch, the stack's Rx queue count and igb's ring count
  can disagree until the next open.

--

igb: keep the stack's Rx queues that still have an XSK pool

This patch adds igb_set_real_num_queues(). When igb lowers its own queue
counts after a VF enable or an MSI-X to MSI fallback on resume, the helper
keeps the stack's real Rx queue count up to the highest queue that still
has a zero-copy XSK pool. That way the pool can still be found and
disabled, and the count is lowered at the next open.

Closes: https://lore.kernel.org/netdev/xupy6jbpnziq2qji54zjbvm7neggrwkxg3sfrhlolmrd6ysifl@zptk6ynkbu5f/

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 5774a4d3c9810..9752350ffc68b 100644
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

[Severity: Low]
Until the next open, can this leave the stack advertising Rx queues that
have no ring behind them?

For example, say a zero-copy pool is bound to queue 2. A VF enable or an
MSI-X to MSI fallback then lowers adapter->num_rx_queues to 1, but
real_num_rx_queues stays at 3. Queue 1 has no ring, yet the stack still
counts it as real.

In that window, a new AF_XDP bind to queue 1 passes the check in
xsk_reg_pool_at_qid():

net/xdp/xsk.c:xsk_reg_pool_at_qid() {
    ...
	if (queue_id >= max(dev->real_num_rx_queues,
			    dev->real_num_tx_queues))
		return -EINVAL;
    ...
}

With XDP_COPY, xp_assign_dev() returns 0 straight away. With default
flags, ndo_bpf(XDP_SETUP_XSK_POOL) reaches igb_xsk_pool_enable(), which
rejects the queue:

drivers/net/ethernet/intel/igb/igb_xsk.c:igb_xsk_pool_enable() {
    ...
	if (qid >= adapter->num_rx_queues)
		return -EINVAL;
    ...
}

xp_assign_dev() then falls back to copy mode and returns 0.

So the bind succeeds, but the socket never gets any Rx traffic, because no
ring has queue_index 1. On Tx, real_num_tx_queues follows the device, so
__xsk_generic_xmit() skips the socket and returns no error:

net/xdp/xsk.c:__xsk_generic_xmit() {
    ...
	if (xs->queue_id >= xs->dev->real_num_tx_queues)
		goto out;
    ...
}

Before this patch, igb would have lowered real_num_rx_queues to 1 and the
same bind would have failed with -EINVAL.

Is this window intended? Or should binds to queues at or above
adapter->num_rx_queues still be refused while the count is held up?

> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130213740.3323814-1-antonio%40mandelbit.com
