Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC87D606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 21:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=B0Qxeg8o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSuKJzOI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B884A40580;
	Tue,  8 Dec 2026 21:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BgcYAHXISukV; Tue,  8 Dec 2026 21:50:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CF8A840588
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796766620;
	b=nvKggjmiQbV3m0x74UAkyyObLqEonFE+JvKgt0TqXEj3BWT5xYH1nRk3eF3zPWacoEix
	 AhsyPrsZb1e6zF9ncJWdMMu9yHXk5ze15ST5rcy/fZv/geFeHJt0GWYsZtRYGhu4viOSi
	 aq8aucKaWYL8VZXbzFOztuZH6t/22CXbGHlmDoPnIgz3Tf7mk7FzRju19KTi9pcLm8YgP
	 2wUQr6qvOHBpViMnqGZdBO9PN6/hGU9Y45TUYLiOBuslIEnFqCmH70Ol8MEVKx4uFuawa
	 goKHRGSgojH0e5Oms+6TiyH3P2qycqSDM9dmvw/KU9Uu5cwP28n6F8fdYoq4SQw3HJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796766620;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=wUaQhf7tbI4BeuZlOr1dQehWfqj7CSgVy4Vo5D2ibKc=;
	b=afq1NeHizXEG890LuvFjF8BZJghkGEzKJrVQjlTfeqWtb00sQETaG5cosMbXq+lEZ878
	 xmBHgiWFCY2Sb5jX2HwvKZd4EnShuhyJJJX/7XrD1nSOgZLArvPFQmbrtjn5nBHkPwksT
	 PO66dqNV1fDQOclxcKrf5mByov+p1St9dKl9Ri6f+phPPllwyNvaKFIuhXq+a1khA/KOo
	 ZjZeDs2exUcVt1mlq8Cwm92AEroCBRxwMwFZLeClrMwycydIhJ5uHhy69xHiNMHYYoMuU
	 J+X/m0Q5qItghCecT4w+aVCz+APoP7iORhp3WrEYqqA5WUEPk5xkH7uHqb71a//BMmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796766620;
	bh=wUaQhf7tbI4BeuZlOr1dQehWfqj7CSgVy4Vo5D2ibKc=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=B0Qxeg8o7rIKmBY2zyIL7jbIVNFoU0GllSi2xQb80c+Q2F0IEs6S4xzBW9kzOdSZn
	 1c6lgQs5u1N8mpZl9GDqaCzZH0bVHremJgxNnwqPISZ3dXM4FV23Kihwc1y2cDjfQ+
	 QZsieXgDSOJYP/Tn3L6WejI+FmUCyqU4vqU6LNlQQFmR7kSkbuiWlzI518poxbhH27
	 HQ0XpeKA9yUg1wJA8wGwS9Gx8R62xS4VDxX6KXpcOcC+T0gIpt1Mo66WFsezIBflYg
	 yTgnw/P5dkeouzuBDmQh6IHLnwzqMQLNSqOI60D1N+sSr3Ik54yNCE4EgczeD+6+Fq
	 GPdcjLZdLMziw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF8A840588;
	Tue,  8 Dec 2026 21:50:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A7EAA18CF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 95950400F2
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hagdM394jnwO for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 21:50:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 83749400DB
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=eSuKJzOI
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 83749400DB
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2E56460103;
 Tue,  8 Dec 2026 21:50:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC26B1F0092B;
 Tue,  8 Dec 2026 21:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796766614;
 bh=wUaQhf7tbI4BeuZlOr1dQehWfqj7CSgVy4Vo5D2ibKc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eSuKJzOIX9GnihciP52x/oXIg6f9zuQs1kWnVGPLJyCQvJfSIB/6KNVoWWgQj/oqe
 uUQ8bbxyfVfwlXfPlWsraC7mzzPAY9Gx+uUernUWhluZ5JpnT3Jwfree/Ul6+NRYtp
 i55jXemNGz1hScChcENjVHktMxPkPvZga50ULJnMeYk7hfEIUDQMk0T5lIepzZ1Sl7
 3GxuenQQL4ahYa0g+HisjidVJCpL5Oq11qDZel5+5lJGEtbsEmYd0nkiHo9vaEaTL9
 vtTS0Zk9JMcfqKGLxTp23lhgWI3qVe5v9WmHk1UxpwrUfE/hkRffivUUnfbPeUeL1m
 L0RNtV5U2a94g==
Message-ID: <sashiko-outbox-257556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 1/6] e1000e: clean the Tx ring from NAPI in
 MSI-X mode
To: "Matteo Croce" <technoboy85@gmail.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261204204400.87468-2-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-2-technoboy85@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:50:14 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] e1000e: races in e1000e_poll() and e1000_set_itr() across MSI-X
  vectors
- [Medium] e1000e: shared MSI-X NAPI causes cross-CPU bouncing and
  double polling
- [Medium] e1000e: dynamic ITR leaves Tx EITR unthrottled and breaks
  bulk NAPI pacing
--

commit 9a9875e7f038fac7ec2cf9eee02578203a2bbf61
Author: Matteo Croce <technoboy85@gmail.com>

e1000e: clean the Tx ring from NAPI in MSI-X mode

This patch changes the 82574 MSI-X Tx interrupt handler to schedule the
shared NAPI instance instead of cleaning the Tx ring in hardirq context,
cleans Tx unconditionally in e1000e_poll(), and re-enables both Rx and Tx
interrupts when polling finishes.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 6f85dab5c55c5..996bd6f5fa834 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -1934,18 +1934,17 @@ static irqreturn_t e1000_intr_msix_tx(int __alway=
s_unused irq, void *data)
>  {
>  	struct net_device *netdev =3D data;
>  	struct e1000_adapter *adapter =3D netdev_priv(netdev);
> -	struct e1000_hw *hw =3D &adapter->hw;
> -	struct e1000_ring *tx_ring =3D adapter->tx_ring;
> -
> -	adapter->total_tx_bytes =3D 0;
> -	adapter->total_tx_packets =3D 0;
> -
> -	if (!e1000_clean_tx_irq(tx_ring))
> -		/* Ring was not completely cleaned, so fire another interrupt */
> -		ew32(ICS, tx_ring->ims_val);
> =20
> -	if (!test_bit(__E1000_DOWN, &adapter->state))
> -		ew32(IMS, adapter->tx_ring->ims_val);
> +	/* Tx completions are processed in NAPI context, the Tx interrupt is
> +	 * re-enabled when polling is done.
> +	 */
> +	if (napi_schedule_prep(&adapter->napi)) {
> +		adapter->total_tx_bytes =3D 0;
> +		adapter->total_tx_packets =3D 0;
> +		adapter->total_rx_bytes =3D 0;
> +		adapter->total_rx_packets =3D 0;
> +		__napi_schedule_irqoff(&adapter->napi);
> +	}
> =20
>  	return IRQ_HANDLED;
>  }

[Severity: Medium]
Can sharing adapter->napi across the separate Rx and Tx MSI-X vectors cause
cross-CPU NAPI bouncing and redundant double polling under bidirectional
traffic?

e1000_configure_msix() maps RXQ0 and TXQ0 to separate vectors with per-vect=
or
auto-masking, and neither handler masks the sibling vector.  While NAPI is
polling from one vector, the peer vector can fire, set NAPIF_STATE_MISSED,
and force napi_complete_done() to schedule a redundant second poll.

Alternating Rx and Tx interrupts also bounce adapter->napi, ring, and GRO
state across CPUs when the two vectors have different IRQ affinities, and
prevent Rx and Tx completions from running in parallel.  Using a dedicated
napi_struct for Tx or combining Rx and Tx on a single MSI-X vector would
avoid this contention.

[Severity: Medium]
Does leaving tx_ring->itr_register unthrottled defeat dynamic ITR moderation
now that Tx interrupts drive adapter->napi?

e1000_configure_msix() programs the Tx EITR once at the initial 20,000 ints=
/s
(50 us) rate, while e1000_set_itr() only stages updates for rx_ring and
e1000_intr_msix_tx() never writes tx_ring->itr_register.

Because e1000_intr_msix_tx() now wakes NAPI and zeroes both Rx and Tx
counters every 50 us, e1000_update_itr() sees a 5x shorter window than the
250 us bulk_latency expects.  This trips the bytes < 6000 threshold, pushes
ITR back to low_latency, and leaves Tx outside non-gigabit or AIM clamping.

[ ... ]

> @@ -2704,7 +2703,8 @@ static int e1000e_poll(struct napi_struct *napi, in=
t budget)
>  			e1000_set_itr(adapter);
>  		if (!test_bit(__E1000_DOWN, &adapter->state)) {
>  			if (adapter->msix_entries)
> -				ew32(IMS, adapter->rx_ring->ims_val);
> +				ew32(IMS, adapter->rx_ring->ims_val |
> +					  adapter->tx_ring->ims_val);
>  			else
>  				e1000_irq_enable(adapter);
>  		}

[Severity: High]
Can calling e1000_set_itr() and unmasking both MSI-X causes after
napi_complete_done() race with the unmasked sibling vector?

Because RXQ0 and TXQ0 are auto-masked independently in hardware, once
napi_complete_done() clears NAPIF_STATE_SCHED, the sibling vector can fire
before e1000e_poll() finishes updating ITR and writing IMS:

CPU0 (e1000e_poll)                CPU1 (e1000_intr_msix_tx)
napi_complete_done()
  clears NAPIF_STATE_SCHED
                                  napi_schedule_prep(&adapter->napi)
                                    zeroes adapter->total_{tx,rx}_*
                                    __napi_schedule_irqoff()
                                  e1000e_poll() starts
e1000_set_itr(adapter)            <-- data race on counters and ITR fields
ew32(IMS, rx_ims | tx_ims)        <-- unmasks IRQs during CPU1 poll

This corrupts ITR state and prematurely re-enables both MSI-X vectors while
CPU1's NAPI instance is scheduled, polling, or keeping IRQs masked for
busy-polling or napi_defer_hard_irqs.

A second race occurs on Tx-triggered polls: RXQ0 stays unmasked and
e1000_intr_msix_rx() reads rx_ring->set_itr and rx_ring->itr_val before
napi_schedule_prep().  Racing with e1000_set_itr() can drop ITR updates or,
if FLAG2_DISABLE_AIM zeroes rx_ring->itr_val between reads, divide by zero.

Using a separate napi_struct per MSI-X vector or combining Rx and Tx onto o=
ne
MSI-X vector would close both race windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204400.8746=
8-1-technoboy85@gmail.com?part=3D1
