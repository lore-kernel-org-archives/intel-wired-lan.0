Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FABE606A335
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 22:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MSP1qVgJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LH/lcWlf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D414403D6;
	Tue,  1 Dec 2026 22:20:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OBFHrODakbF4; Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 657054053E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163643;
	b=kEfr6cJf1ZBFdz80xOtIZ2Tbr7vYkznWEGLruBpB66icbvJ23UbKRF3wRegeZzCC4plY
	 GoPhxeitj0D0MkbzJhriVI3vLyWVekqa7nkY+CRvm5JCP5auTvUVWgSGMXncjzrHf0ltS
	 7lqQV+jX7MJBqwJCUn6mXvJev1FfZmRtdA91xCMiOYNbsLFfOgjWa2rSNPojjrAPx1ZFv
	 A0eJe63GVFdcykcNKqrs/aX6gGYslvr1gvQ6/9Al70HpbgD3AX8cyvQ+Ej4b6f7keDZHp
	 ngKsjZuxAFwWjTNwG50MTvw7okswKg6uKc9V4+3H/kYQllch7kUmxXTTW2H/rw6IzZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163643;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WfUoyhL9y2B0GtQlKof6uH9jqSpfzNC3Sb91g7FLb78=;
	b=FChqbOKI+zgigrq7XetjNjxKxwg8IypC3praank/Bmblgexkcf5WqtTw41UFoB3QSvKF
	 UWbgoLLn7yyyQGi2PnBySmwenUNWkjT5/yKdWFbu9K0SMwJ7bB97mB/3j0qn0Zx+Ylfi6
	 L9KjhSD4oSn597MKxIXPNeDn25FQP3E/3UvUb/HpJ8M/RZtx6orAC+2wLBQ26CiWTqRg5
	 tykuWRaJ9Nu/eAsBOjG5GCUoHNc/CD5WfaK8sm9DHV+SI1trhOItjZTUFf0UqH+d9P6A6
	 073kRcXRkhW7LiGd39cx9wV/PGA+G+v1HFUMRAgKaUcEwF84DepksgnFcVYgY3yAW3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LH/lcWlf";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796163643;
	bh=WfUoyhL9y2B0GtQlKof6uH9jqSpfzNC3Sb91g7FLb78=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MSP1qVgJo/Wq4YaI5Oyc0wUfMbrH8XGZfk1r3CWc9Ix/9AZPiswaBVOyuLrpD4H09
	 /a1Q970PytnKnMtOHIKcRv1H2m2NPirR9LOCEdVeiSv8W2ZuXKBUvMHuhmpWSXYbYc
	 JPkQkeHzwYhG6/7K0QZlCzfqk8KL+zTyOtBwhh2Ur7Q2VrMF8A3tNGFaNdXWtvDVGn
	 S9o2MYCvnQ9++bkFFBHSJhUhZisn1eXtFPxpT0eiyTFYzJHtUDb2NFZUN0UW1MX4WD
	 51YiXw2tCWE9q0xEMEGQFOTHDY+Ku+n/MqNuqU+/uW4/kmFv3vshmdTBRIHQDtBUoQ
	 TkDT6HGr1Z0gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 657054053E;
	Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EDA2AFC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9AF604053E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yZoGrNnagBdd for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 22:20:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 91C20403D6
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LH/lcWlf
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 91C20403D6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2A44A601E3;
 Tue,  1 Dec 2026 22:20:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565BD1F00893;
 Tue,  1 Dec 2026 22:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796163638;
 bh=WfUoyhL9y2B0GtQlKof6uH9jqSpfzNC3Sb91g7FLb78=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=LH/lcWlf60on6Z+Kqki6n98Th6REQLrjwHPOI/Dw3SZ1IeIq7WFztevsj7EjC8soy
 9uprcuHO6a9vZnP2KDc87RELawg40wQNnFIcTTOEgkBQ2vSoGzqIGtgsOH74DRAS3s
 j+GrjYOuO9Y2BhJMN7d4hfCqdY185ZUDS+Rgymt9VcrMWGhRBzC5suFXdi6zRHJtOP
 JnrQwCfNUT/E/YoYOtSQQyQgpNjs/Dy1JrwlMc6HnulPInT+p2bJMvgRv9dlQHcSUD
 LN+njxDOhP3hrE6ZKGFsVCqATcSUMHDyjlE3yTxtiDB54pJdrQvBzAwG2S9fnae1Og
 zQQI93MeFaxLw==
Subject: Re: [PATCH net v6 3/7] igb: fix RTNL assertion when resuming from
 runtime suspend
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
Date: Tue, 01 Dec 2026 22:20:36 +0000
Message-ID: <179616363685.3146.13049074289378045040@kernel.org>
In-Reply-To: <20261130213740.3323814-4-antonio@mandelbit.com>
References: <20261130213740.3323814-4-antonio@mandelbit.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, the runtime-resume path still hits the RTNL
  assertion the patch says it fixes.

--

igb: fix RTNL assertion when resuming from runtime suspend

On runtime resume, __igb_open() no longer calls netif_set_real_num_queues(),
since RTNL is not held there. A new rtnl_resume_task work item does it
later under RTNL. Until that work runs, igb_xmit_frame() drops packets on
stack queues beyond adapter->num_tx_queues.

Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 2fb9615d3bab3..5774a4d3c9810 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4181,16 +4209,15 @@ static int __igb_open(struct net_device *netdev, bool resuming)
>  	if (err)
>  		goto err_req_irq;
>  
> -	/* Notify the stack of the actual queue counts. */
> -	err = netif_set_real_num_tx_queues(adapter->netdev,
> -					   adapter->num_tx_queues);
> -	if (err)
> -		goto err_set_queues;
> -
> -	err = netif_set_real_num_rx_queues(adapter->netdev,
> -					   adapter->num_rx_queues);
> -	if (err)
> -		goto err_set_queues;
> +	/* Notify the stack of the actual queue counts. This needs RTNL: on
> +	 * runtime resume igb_rtnl_resume_task() does it.
> +	 */
> +	if (rtnl_held) {
> +		err = netif_set_real_num_queues(netdev, adapter->num_tx_queues,
> +						adapter->num_rx_queues);
> +		if (err)
> +			goto err_set_queues;
> +	}
>  
>  	/* From here on the code is the same as igb_up() */
>  	clear_bit(__IGB_DOWN, &adapter->state);

[Severity: Medium]
Does runtime resume still hit an RTNL assertion a few lines below this?
Only netif_set_real_num_queues() checks rtnl_held. The loop right after
clear_bit() still runs on every path:

__igb_open() {
    ...
	for (i = 0; i < adapter->num_q_vectors; i++) {
		napi = &adapter->q_vector[i]->napi;
		napi_enable(napi);
		igb_set_queue_napi(adapter, i, napi);
	}
    ...
}

igb_set_queue_napi() calls netif_queue_set_napi() for the rx and tx ring
of each vector. netif_queue_set_napi() in net/core/dev.c does:

	netdev_assert_locked_ops_compat_or_invisible(dev);

For a registered igb netdev that doesn't use the instance ops lock, this
becomes ASSERT_RTNL(). The resulting path would be:

igb_runtime_resume()
  __igb_resume(dev, true)
    __igb_open(netdev, true, false)
      igb_set_queue_napi()
        netif_queue_set_napi()
          ASSERT_RTNL()

If so, every async runtime resume of a running interface would still
print "RTNL: assertion failed" with a WARN. The rxq->napi and txq->napi
pointers would also still be written without RTNL.

Also, igb_rtnl_resume_task() only restores the real queue counts.
__igb_shutdown() calls igb_clear_interrupt_scheme(), which frees the
q_vectors. Should the work item also link the queues to the new NAPIs
under RTNL?

A later patch in the series seems to fix this: "igb: link queues to
NAPIs under RTNL after runtime resume". It wraps igb_set_queue_napi() in
__igb_open() in an if (rtnl_held) check. It also calls a new
igb_link_queue_napis() from igb_rtnl_resume_task().

Could that change be folded into this commit? As it stands, this commit
is a bisect point that still triggers the assertion its subject says it
fixes.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130213740.3323814-1-antonio%40mandelbit.com
